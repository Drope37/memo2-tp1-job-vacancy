class ApplicationError < StandardError
  DEFAULT_MESSAGE = 'Please review the errors'.freeze

  def initialize(msg = DEFAULT_MESSAGE)
    super
  end
end

class DuplicatedApplicationError < StandardError
  DEFAULT_MESSAGE = 'You cannot apply to the same job offer twice'.freeze

  def initialize(msg = DEFAULT_MESSAGE)
    super
  end
end

class AgeRestrictionApplicationError < StandardError
  DEFAULT_MESSAGE = 'You need to be at least 18 years old to apply for a job'.freeze

  def initialize(msg = DEFAULT_MESSAGE)
    super
  end
end

class InexistentOfferError < StandardError
  DEFAULT_MESSAGE = 'Inexistent offer'.freeze

  def initialize(msg = DEFAULT_MESSAGE)
    super
  end
end

class UnauthorizedOfferAccessError < StandardError
  DEFAULT_MESSAGE = 'Unauthorized offer access'.freeze

  def initialize(msg = DEFAULT_MESSAGE)
    super
  end
end

class DuplicatedEmailError < StandardError
  DEFAULT_MESSAGE = 'Email already registered'.freeze

  def initialize(msg = DEFAULT_MESSAGE)
    super
  end
end

class InvalidUserError < StandardError
  def initialize(messages)
    super(messages.join(', '))
  end
end

class TooManyTagsError < StandardError
  DEFAULT_MESSAGE = 'Too many tags'.freeze

  def initialize(msg = DEFAULT_MESSAGE)
    super
  end
end

class TagTooManyCharactersError < StandardError
  DEFAULT_MESSAGE = 'Too many characters in tags'.freeze

  def initialize(msg = DEFAULT_MESSAGE)
    super
  end
end

class UnknownPlanError < StandardError
  DEFAULT_MESSAGE = 'Unknown plan'.freeze

  def initialize(msg = DEFAULT_MESSAGE)
    super
  end
end

class OfferLimitReachedError < StandardError
  def initialize(limit)
    super("You reached the limit of #{limit} offers per month of your plan")
  end
end

class OrgEmailRequiredError < StandardError
  DEFAULT_MESSAGE = 'The Open Source plan requires a .org email'.freeze

  def initialize(msg = DEFAULT_MESSAGE)
    super
  end
end

class WeakPasswordError < StandardError
  DEFAULT_MESSAGE = 'Password is not strong enough'.freeze

  def initialize(msg = DEFAULT_MESSAGE)
    super
  end
end

class InvalidLinkedInProfileError < StandardError
  DEFAULT_MESSAGE = 'Invalid LinkedIn profile URL'.freeze

  def initialize(msg = DEFAULT_MESSAGE)
    super
  end
end
