import '../app_shell_io.dart';

class ShellContent {
  final String? image;
  final String title;
  final String info;
  final String? description;
  final List<String>? items;
  final String? url;
  final List<ShellPlan>? plans;

  const ShellContent({
    this.image,
    required this.title,
    required this.info,
    this.description,
    this.items,
    this.url,
    this.plans,
  });
}

class ShellPlan {
  final String name;
  final String price;
  final String? period;
  final String? description;
  final List<String> features;
  final bool isPopular;
  final String? buttonLabel;

  const ShellPlan({
    required this.name,
    required this.price,
    this.period,
    this.description,
    required this.features,
    this.isPopular = false,
    this.buttonLabel,
  });
}

/// ─────────────────────────────────────────────
/// ZitoKit (Zi_3) App Content Configuration
/// ─────────────────────────────────────────────

abstract class ShellData {
  ShellData._();

  // ─── App Identity ─────────────────────────────────────────
  static const ShellContent appInfo = ShellContent(
    image: ShellImages.logo,
    title: 'ZitoKit',
    info: 'Instant Digital Store Builder',
    description:
        'A digital commerce platform designed to help small businesses '
        'create online stores, manage products and services, receive '
        'customer orders, and simplify everyday business operations.',
  );

  // ─── Splash ───────────────────────────────────────────────
  static const ShellContent appSplash = ShellContent(
    image: ShellImages.logo,
    title: 'ZitoKit',
    info: 'Launch your store in minutes',
    description: 'Powered by ZiCore',
  );

  // ─── Onboarding ───────────────────────────────────────────
  static const List<ShellContent> onboarding = [
    ShellContent(
      image: ShellImages.onBoarding1,
      title: 'Create Your Store in 5 Minutes',
      info: 'Set up products or services instantly with zero technical setup.',
    ),
    ShellContent(
      image: ShellImages.onBoarding1,
      title: 'Replace WhatsApp Ordering Chaos',
      info: 'Turn chats into structured orders with a simple system.',
    ),
    ShellContent(
      image: ShellImages.onBoarding1,
      title: 'Share Your Store Link',
      info: 'Customers browse and order directly from your public store page.',
    ),
  ];

  // ─── ZGate ────────────────────────────────────────────────
  static const ShellContent zGate = ShellContent(
    title: 'Welcome to ZitoKit',
    info: 'Sign in or create an account\nand launch your digital store instantly.',
  );

  // ─── Auth ─────────────────────────────────────────────────
  static const ShellContent register = ShellContent(
    image: ShellImages.logo,
    title: 'Create Your Store Owner Account',
    info: 'Start building your online store in minutes.',
  );

  static const ShellContent login = ShellContent(
    image: ShellImages.logo,
    title: 'Welcome Back',
    info: 'Continue managing your store and orders.',
  );

  static const ShellContent forgotPassword = ShellContent(
    title: 'Forgot Password?',
    info: "Enter your email and we’ll send you a reset link.",
  );

  static const ShellContent resetPassword = ShellContent(
    title: 'Reset Password',
    info: 'Set a new password for your ZitoKit account.',
  );

  static const ShellContent editProfile = ShellContent(
    title: 'Update Profile',
    info: 'Keep your store owner details up to date.',
  );

  // ─── About App ────────────────────────────────────────────
  static const ShellContent appAbout = ShellContent(
    image: ShellImages.logo,
    title: 'ZitoKit',
    info: 'Empowering businesses through simple digital commerce.',
    url: 'https://zitokit.app/about',
    description:
        'ZitoKit is a digital store creation and management platform '
        'designed to help small businesses establish their online presence. '
        'Our goal is to make digital commerce accessible, manageable, '
        'and practical for entrepreneurs without requiring advanced '
        'technical knowledge.',
    items: [
      '1: Introduction\n'
          'ZitoKit is built to simplify the process of taking a business online. '
          'It provides business owners with tools to create digital storefronts, '
          'organize their offerings, and manage incoming customer orders '
          'through a centralized platform.',

      '2: Our Mission\n'
          'Our mission is to help small and growing businesses move from '
          'informal selling methods to organized digital commerce. We aim '
          'to reduce operational complexity and make online business tools '
          'accessible to entrepreneurs regardless of their technical background.',

      '3: Our Vision\n'
          'We envision a future where every small business can establish '
          'a professional digital presence, connect with customers online, '
          'and manage its daily business activities through simple technology.',

      '4: Why We Built ZitoKit\n'
          'Many small businesses depend on scattered messages, manual order '
          'tracking, and social media conversations to manage sales. These '
          'methods can become difficult as a business grows. ZitoKit aims '
          'to bring essential store operations together in one organized system.',

      '5: What ZitoKit Offers\n'
          'ZitoKit provides digital storefront creation, product and service '
          'management, category organization, customer ordering, and order '
          'management tools. Available functionality may evolve as the '
          'platform continues to develop.',

      '6: Who Can Use ZitoKit\n'
          'ZitoKit is designed for entrepreneurs, retailers, local shops, '
          'service providers, independent sellers, startups, and small '
          'business owners who want to establish or improve their digital presence.',

      '7: Digital Storefronts\n'
          'Every supported business can create a public-facing store page '
          'where customers can explore available products or services and '
          'submit orders using the ordering functionality provided by the platform.',

      '8: Simplifying Business Operations\n'
          'Our platform aims to reduce dependence on manual processes by '
          'organizing products, services, and orders in a centralized environment. '
          'This helps store owners maintain a clearer view of their business activities.',

      '9: Our Core Features\n'
          'Core platform capabilities include store creation, product and '
          'service listings, category management, customer ordering, order '
          'status management, and a business dashboard.',

      '10: Benefits for Small Businesses\n'
          'ZitoKit helps businesses establish a shareable online presence, '
          'present their offerings in an organized format, simplify order '
          'collection, and provide customers with a convenient way to browse '
          'and submit orders.',

      '11: Our Approach to Technology\n'
          'We focus on building practical, accessible, and user-friendly '
          'technology. We continuously evaluate opportunities to improve '
          'platform usability, reliability, and functionality.',

      '12: Our Commitment to Users\n'
          'We aim to provide a straightforward digital commerce experience '
          'and improve our platform based on user needs, feedback, and '
          'changing business requirements.',

      '13: Continuous Improvement\n'
          'ZitoKit is an evolving platform. Features, interfaces, and '
          'services may be updated, expanded, or modified as development '
          'progresses.',

      '14: Contact and Support\n'
          'For questions, feedback, or assistance regarding ZitoKit, '
          'users can contact our support team through the official '
          'communication channels listed in the Contact Us section.',
    ],
  );

  // ─── Features ─────────────────────────────────────────────
  static const ShellContent appFeatures = ShellContent(
    title: 'Features',
    info: 'Core System (April 2026)',
    items: [
      '1: Store creation with instant public store link (slug-based).',
      '2: Category management (Products / Services).',
      '3: Unified item system (products + services).',
      '4: Cart-based ordering system (web).',
      '5: Guest checkout (name + phone only).',
      '6: Order management with status tracking.',
      '7: Basic dashboard (orders + items summary).',
      '8: Firebase Auth-based store owner system.',
    ],
  );

  // ─── Terms & Conditions ───────────────────────────────────
  static const ShellContent appTermsConditions = ShellContent(
    title: 'Terms & Conditions',
    info: 'Please read these terms carefully before using ZitoKit.',
    url: 'https://zitokit.app/terms',
    description:
        'These Terms and Conditions govern access to and use of the '
        'ZitoKit platform. By creating an account or using our services, '
        'you acknowledge that you have read and understood these terms.',
    items: [
      '1: Acceptance of Terms\n'
          'By accessing, registering for, or using ZitoKit, you agree to '
          'comply with these Terms and Conditions and any applicable policies. '
          'If you do not agree with these terms, you should discontinue '
          'using the platform.',

      '2: About the Platform\n'
          'ZitoKit provides digital tools that allow business owners to '
          'create and manage online storefronts, organize products and '
          'services, and receive customer orders. Platform features may '
          'change as the service develops.',

      '3: Eligibility\n'
          'You must have the legal capacity and authority to enter into '
          'an agreement under applicable law to create and operate an account. '
          'If you use ZitoKit on behalf of a business, you confirm that '
          'you are authorized to represent that business.',

      '4: Account Registration\n'
          'Users must provide accurate and reasonably up-to-date information '
          'during registration. You are responsible for maintaining the '
          'accuracy of your account details and updating them when necessary.',

      '5: Account Security\n'
          'You are responsible for protecting your login credentials and '
          'for activities performed through your account. Notify us promptly '
          'if you believe your account has been accessed without authorization.',

      '6: Store Ownership\n'
          'Store owners are responsible for their stores, business information, '
          'products, services, pricing, descriptions, and other content they '
          'publish using ZitoKit. Creating a store does not transfer ownership '
          'of your business or its intellectual property to ZitoKit.',

      '7: User Responsibilities\n'
          'You agree to use ZitoKit responsibly and provide truthful information. '
          'You must ensure that your use of the platform complies with all '
          'applicable laws, regulations, and third-party rights.',

      '8: Product and Service Listings\n'
          'Store owners are responsible for ensuring that their listings '
          'are accurate, lawful, and not misleading. Descriptions, availability, '
          'prices, images, and other listing information must be maintained '
          'by the relevant store owner.',

      '9: Customer Orders\n'
          'ZitoKit provides ordering functionality that enables customers '
          'to submit orders to participating stores. Store owners are '
          'responsible for reviewing, confirming, fulfilling, or declining '
          'orders according to their business policies.',

      '10: Payments and Transactions\n'
          'Unless a specific payment integration is expressly provided, '
          'ZitoKit does not itself collect or process customer payments. '
          'Store owners are responsible for communicating payment methods, '
          'collecting payments, issuing refunds, and resolving transaction '
          'disputes directly with customers.',

      '11: Shipping and Fulfillment\n'
          'Store owners are responsible for delivery arrangements, shipping '
          'charges, product availability, fulfillment, and communication '
          'with their customers. ZitoKit does not guarantee the delivery '
          'or quality of products and services offered by independent stores.',

      '12: Prohibited Activities\n'
          'Users must not use ZitoKit for unlawful activities, fraudulent '
          'transactions, deceptive listings, harmful content, unauthorized '
          'access, spam, malware distribution, or activities that interfere '
          'with the security and proper operation of the platform.',

      '13: Content Ownership\n'
          'Users generally retain ownership of the original business content '
          'they submit to ZitoKit. By publishing content, you grant ZitoKit '
          'permission to host, store, display, and process that content as '
          'reasonably necessary to operate and provide the platform.',

      '14: Intellectual Property\n'
          'ZitoKit software, branding, interface designs, logos, and other '
          'platform materials are protected by applicable intellectual '
          'property laws. Users may not copy, redistribute, reverse engineer, '
          'or commercially exploit protected platform materials without '
          'appropriate authorization.',

      '15: Third-Party Services\n'
          'Certain platform functions may rely on third-party infrastructure '
          'and services. Such services may have separate terms, policies, '
          'availability requirements, and limitations.',

      '16: Platform Availability\n'
          'We aim to maintain a reliable service but cannot guarantee '
          'uninterrupted or error-free availability. Maintenance, technical '
          'issues, internet connectivity, and third-party service disruptions '
          'may temporarily affect functionality.',

      '17: Service Changes\n'
          'We reserve the ability to improve, update, introduce, or discontinue '
          'features where reasonably necessary for development, security, '
          'maintenance, or business operations.',

      '18: Account Suspension\n'
          'We may restrict or suspend access where we reasonably believe '
          'that an account violates these terms, creates a security risk, '
          'or is involved in unlawful or harmful activity. Where appropriate, '
          'we may provide notice and an opportunity to resolve the issue.',

      '19: Account Termination\n'
          'Users may stop using the platform and request account closure '
          'through available support channels. Account closure and associated '
          'data handling remain subject to applicable legal requirements '
          'and legitimate operational needs.',

      '20: Limitation of Liability\n'
          'To the extent permitted by applicable law, ZitoKit is not liable '
          'for indirect, incidental, special, or consequential losses arising '
          'from use of the platform, including losses related to independent '
          'store transactions, business interruptions, or user-managed content.',

      '21: Disclaimer of Warranties\n'
          'ZitoKit is provided on an as-available basis. We do not guarantee '
          'that the platform will always meet every business requirement, '
          'remain uninterrupted, or operate without errors. Nothing in these '
          'terms excludes warranties or rights that cannot legally be excluded.',

      '22: Changes to Terms\n'
          'We may revise these terms as our services, business operations, '
          'or legal obligations change. Updated versions will be published '
          'through appropriate channels. Continued use after changes take '
          'effect constitutes acceptance where permitted by applicable law.',

      '23: Governing Law\n'
          'These terms are subject to applicable laws and regulations. '
          'The governing law and dispute resolution arrangements should '
          'be interpreted in accordance with the applicable legal jurisdiction '
          'of the ZitoKit operating entity.',

      '24: Contact Information\n'
          'For questions or concerns regarding these Terms and Conditions, '
          'please contact us at support@ZitoKit.app or through our official '
          'website.',
    ],
  );

  // ─── Privacy Policy ───────────────────────────────────────
  static const ShellContent appPrivacyPolicy = ShellContent(
    title: 'Privacy Policy',
    info: 'Your privacy matters. Learn how ZitoKit handles information.',
    url: 'https://zitokit.app/privacy',
    description:
        'This Privacy Policy explains how ZitoKit collects, uses, '
        'stores, and handles information when users access our platform, '
        'create digital stores, or interact with participating businesses.',
    items: [
      '1: Introduction\n'
          'ZitoKit respects user privacy and aims to handle personal '
          'and business information responsibly. This policy describes '
          'the information practices associated with our platform and '
          'explains how information may be used to provide our services.',

      '2: Information We Collect\n'
          'Depending on how you use ZitoKit, we may collect information '
          'such as account details, business information, store content, '
          'customer order details, and technical information required '
          'to operate and maintain the platform.',

      '3: Account Information\n'
          'When a store owner registers, information such as name, email '
          'address, authentication details, and other submitted profile '
          'information may be collected to establish and manage the account.',

      '4: Business and Store Information\n'
          'Store owners may provide business names, descriptions, contact '
          'details, categories, logos, images, and other information used '
          'to create and maintain their digital storefronts.',

      '5: Product and Service Information\n'
          'Information about products and services, including titles, '
          'descriptions, prices, images, categories, and availability, '
          'may be stored and displayed as part of the store functionality.',

      '6: Customer and Order Information\n'
          'When customers submit orders, information such as customer '
          'names, phone numbers, order details, and other checkout '
          'information requested by the store may be collected and '
          'made available to the relevant store owner.',

      '7: Device and Technical Information\n'
          'We or our infrastructure providers may process limited '
          'technical information such as device type, application version, '
          'IP address, diagnostic information, and system logs where '
          'necessary for security, troubleshooting, and service operation.',

      '8: How We Use Information\n'
          'Information may be used to create and manage accounts, display '
          'storefronts, process customer orders, provide platform features, '
          'maintain security, troubleshoot technical problems, communicate '
          'important updates, and improve the overall user experience.',

      '9: Data Storage\n'
          'Information is stored using the infrastructure and services '
          'configured for the ZitoKit platform. Certain information may '
          'be processed or stored by third-party infrastructure providers '
          'acting in connection with service delivery.',

      '10: Firebase and Third-Party Services\n'
          'ZitoKit uses Firebase-based authentication and may use other '
          'Google Firebase services for application functionality and '
          'data management. The exact services and data processed depend '
          'on the features enabled in the application. Third-party providers '
          'may process information under their own privacy terms.',

      '11: Data Sharing\n'
          'We do not sell personal information as a business practice. '
          'Information may be shared with relevant store owners when '
          'customers submit orders and with service providers when '
          'necessary to operate, secure, and maintain the platform. '
          'Information may also be disclosed when required by law.',

      '12: Public Store Information\n'
          'Information that store owners choose to publish on their public '
          'storefronts may be visible to visitors. Store owners should '
          'avoid publishing private, confidential, or unnecessary personal '
          'information in public listings.',

      '13: Data Security\n'
          'We use available technical and organizational measures intended '
          'to protect information against unauthorized access, alteration, '
          'loss, or disclosure. However, no online service or electronic '
          'storage method can guarantee absolute security.',

      '14: Data Retention\n'
          'Information may be retained for as long as reasonably necessary '
          'to provide services, maintain accounts, support business '
          'operations, resolve disputes, meet legal obligations, and '
          'enforce applicable agreements.',

      '15: Cookies and Similar Technologies\n'
          'Depending on the website and services used, cookies or similar '
          'technologies may be used by our platform or third-party providers '
          'for functionality, preferences, analytics, and performance. '
          'Their use depends on the technologies enabled.',

      '16: Customer Privacy\n'
          'Store owners are responsible for handling customer information '
          'obtained through their stores in accordance with applicable '
          'privacy and data protection laws. Customer information should '
          'only be used for legitimate purposes related to orders and '
          'customer service.',

      '17: User Rights\n'
          'Depending on applicable law, users may have rights to request '
          'access to, correction of, deletion of, or information about '
          'their personal data. Requests may be submitted through our '
          'official support channels.',

      '18: Account and Data Deletion\n'
          'Users may request account closure or deletion of associated '
          'information by contacting our support team. Certain records '
          'may need to be retained where required by law or for legitimate '
          'security, operational, and dispute-resolution purposes.',

      '19: Children’s Privacy\n'
          'ZitoKit is intended for business owners and users who have '
          'the legal capacity to use the platform. We do not knowingly '
          'intend to collect personal information from children in '
          'violation of applicable privacy laws.',

      '20: International Data Transfers\n'
          'Depending on the infrastructure and third-party providers '
          'used, information may be processed or stored in countries '
          'other than the country where a user is located. Such processing '
          'is subject to applicable data protection requirements.',

      '21: Data Breach and Security Incidents\n'
          'If we become aware of a security incident involving personal '
          'information, we will assess the incident and take appropriate '
          'steps in accordance with applicable legal requirements.',

      '22: External Websites and Services\n'
          'ZitoKit may provide links to external websites or services. '
          'We do not control the privacy practices of independent third '
          'parties. Users should review their respective privacy policies '
          'before sharing personal information with them.',

      '23: Policy Updates\n'
          'This Privacy Policy may be updated as platform features, '
          'technology, business practices, or legal requirements change. '
          'The latest version will be made available through our official '
          'website or application.',

      '24: Contact Us\n'
          'For privacy questions, data requests, or concerns regarding '
          'this policy, contact us at support@ZitoKit.app or visit '
          'our official website.',
    ],
  );

  // ─── Subscription Plans ──────────────────────────────────
  static const ShellContent appPlans = ShellContent(
    title: 'Choose Your Plan',
    info: 'Flexible plans designed for businesses of every size.',
    description:
        'Start with the essentials and upgrade as your business grows.',
    plans: [
      ShellPlan(
        name: 'Free',
        price: 'Free',
        description: 'Get started with essential store features.',
        buttonLabel: 'Get Started',
        features: [
          'Create your online store',
          'Public store link',
          'Product and service listings',
        ],
      ),

      ShellPlan(
        name: 'Business',
        price: '\$15',
        period: 'Monthly',
        description: 'Everything you need to manage a growing business.',
        isPopular: true,
        buttonLabel: 'Choose Business',
        features: [
          'Advanced order management',
          'Business performance insights',
          'More customization options',
          'Priority support',
        ],
      ),

      ShellPlan(
        name: 'Premium',
        price: '\$25',
        period: 'Monthly',
        description: 'Advanced capabilities for established businesses.',
        buttonLabel: 'Choose Premium',
        features: [
          'Premium store customization',
          'Advanced business analytics',
          'Additional management tools',
          'Enhanced business capabilities',
        ],
      ),
    ],
  );

  // ─── Contact ──────────────────────────────────────────────
  static const ShellContent appContact = ShellContent(
    title: 'Contact Us',
    info: 'We’re here to support your store journey.',
    url: 'https://zitokit.app/contact',
    items: [
      'Phone: +92 342 4264494',
      'Email: support@ZitoKit.app',
      'Website: www.ZitoKit.app',
    ],
  );

  // ─── Developers ───────────────────────────────────────────
  static const ShellContent appDevelopers = ShellContent(
    title: 'ZiCore',
    info: 'Built by ZiCore Team',
    url: 'https://zicore.dev',
    items: [
      'Phone: +92 000 0000000',
      'Email: hello@zicore.dev',
      'Website: www.zicore.dev',
    ],
  );
}
