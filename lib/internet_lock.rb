class InternetLock
  
  attr_accessor :lock_id, :concurences
  
  def initialize(lock_id, concurences = 1)
    @lock_id = lock_id
    @concurences = concurences
  end
    
  def get_lock(requester_id)
    
    queue_requestor(requester_id)
    
    while ! current_lock_owner_ids.include?(requester_id)
      
      sleep 2
      
    end
    
  end
  
  def release_lock(requester_id)
    
    if current_lock_owner_ids.include?(requester_id)
      
      dequeue_requestor(requester_id)
      
    else
      
      Log.internet_lock("#{requester_id} currently does not hold lock. #{current_lock_owner_ids} is holding lock!")
      
    end
    
  end
  
  private
  
  def queue_requestor(requester_id)
    
    queue = load_queue
    
    queue.push(requester_id)
    
    save_queue(queue)
    
    dump(requester_id)
    
  end

  def dequeue_requestor(requester_id)
    
    queue = load_queue
    
    queue.delete_at( queue.index(requester_id) || queue.length )
    
    save_queue(queue)
    
  end
  
  def current_lock_owner_ids
    load_queue.first(concurences)
  end
  
  def load_queue
    
    return [] if ! File.exists? lock_file
    
    File.readlines(lock_file).map(&:chomp).map(&:strip).select{|line| line!= ''}.map(&:to_i)
    
  end
  
  def save_queue(queue)
    
    File.open(lock_file, 'w'){ |file| file.puts queue.join("\n") }
      
  end
  
  def dump(requester_id)
    File.open(lock_file_dump,'a') do |file|
      file.puts(requester_id)
    end
  end
  
  def lock_file
    "#{lock_dir}/#{lock_id}.lock"
  end
  
  def lock_file_dump
    "#{lock_dir}/#{lock_id}.lock.dump"
  end
  
  def lock_dir
    lock_dir = Rails.root.join('tmp', 'internet_locks')    
    Dir.mkdir lock_dir if ! Dir.exists? lock_dir
    lock_dir
  end
    
end