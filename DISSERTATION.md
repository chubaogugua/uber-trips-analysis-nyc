# Uber Data Analysis and Visualisation

**Chuba Aniwetalu Ogugua**

A report submitted in part fulfilment of the degree of BSc (Hons) in Computing for Business with International Foundation Programme, University of East London (School of Architecture, Computing and Engineering). Module CN6000. Supervisor: Kiran Petal. Submitted on 7 May 2025.

> **About this edition.** This is the written version of my final-year report, corrected in December 2026, so it differs from the version that was assessed. Every result now matches the [Google Colab notebook](https://colab.research.google.com/github/chubaogugua/uber-trips-analysis-nyc/blob/main/uber_analysis.ipynb) in this project, which anyone can run. The Random Forest results come from the notebook's fixed random seed: a mean absolute error of 964.84, a root mean squared error of 1,385.06 and an average percentage error of 9.0%. Other corrections cover the spelling of Gantt, the years and months in the two datasets, the latitude and longitude ranges, the descriptions of the histograms, why Fall has the fewest trips, the busiest base (Weiter), the redrawn figures and the dashboard figures. They also note that repeated rows were kept and that the models do not forecast future months. My student number and the acknowledgements are left out.

## Abstract

**Purpose.** Uber is an on-demand app-based trip company, with a large market share in the transport industry. The company generates large amount of data due to the volume of its operations. Large organisations like Uber can harness the power of data visualisations and the modern data analytics tools available to generate useful insights from the huge raw data that they generate daily. This project aims to analyse and visualise the data Uber trip data to uncover patterns and make future forecast.

**Design/methodology/approach.** This research focuses on the analysis of secondary data related to Uber trips. The aim is to identify trends and patterns within the dataset that can support effective decision-making about future trip activities. The project adopts the Agile Scrum methodology, which allows for flexibility, iterative refinement, and continuous improvement throughout its lifecycle. The implementation phase involves both data storytelling through visualisations and the development of predictive models to forecast future outcomes. Tools used in this project include Python, R, and Microsoft Power BI. The dataset utilised is the publicly available Uber pickup data sourced from Kaggle, a reputable platform for data science and machine learning projects. The project is structured into two main phases: the planning phase and the execution phase. Python and R offer a comprehensive set of libraries suitable for data analysis and the creation of compelling visualisations. Google Colab, a cloud-based coding environment with minimal setup requirements, is employed for conducting the analysis, while Power BI is used to design an interactive dashboard for presenting the findings.

**Findings.** A positive relationship is found to exist between the number of trips and the number of active vehicles, suggesting that trip volume increased as more vehicles became available. The project found that September was the busiest month, followed closely by August, while April had the lowest number of trips. It also found that trip activity peaked towards evening time, and they gradually decreased as the night went on. The project concludes that data-driven strategies are essential for optimising ride-hailing services, improving driver allocation, and enhancing customer satisfaction in the transportation industry.

**Originality/Value.** The gaps identified by this project are the unexplored areas by earlier studies on the trip activities of Uber, the lack of focus on trend analysis, necessary to know if there is a surge or decline in trips across various periods. This project fills this gap by conducting extensive visualisations that help to explore the trends in Uber trips, as well as the effects of trip intensity on Uber business activities. The optimisation technique created will be useful to the company in improving driver allocation. Also, the development of a dashboard ensures that the management can have a high-level overview of the key results in the trip activities within the periods covered.

## Contents

- [Chapter 1: Introduction](#chapter-1-introduction)
- [Chapter 2: Literature Review](#chapter-2-literature-review)
- [Chapter 3: Methodology](#chapter-3-methodology)
- [Chapter 4: Implementation](#chapter-4-implementation)
- [Chapter 5: Evaluation](#chapter-5-evaluation)
- [Chapter 6: Conclusion](#chapter-6-conclusion)
- [References](#references)
- [Appendix A – Initial Project Proposal](#appendix-a--initial-project-proposal)
- [Appendix B – Final Project Proposal](#appendix-b--final-project-proposal)
- [Appendix C – Source Code](#appendix-c--source-code)
- [Appendix D – Uber Data Project Scrum Board on Trello](#appendix-d--uber-data-project-scrum-board-on-trello)
- [Appendix E – Gantt Chart](#appendix-e--gantt-chart)

## Chapter 1: Introduction

### 1.1 Introduction

Ride-sharing services like Uber have been credited with reducing carbon emissions, decreasing the need for extensive parking infrastructure, and providing a more cost-effective mode of transportation in urban areas (Li, 2023). These advantages have positioned companies such as Uber as strong alternatives and competitors to traditional public transportation systems (Li et al., 2021; Diao et al., 2021).

Uber Technologies Inc. is a pioneer in the ride-sharing industry. Through its app-based platform, it connects passengers with drivers who transport them to their destinations. Since its launch, Uber has experienced rapid global growth, expanding to over 900 cities across 84 countries and facilitating more than 14 million rides per day (Uber, 2020). The company’s market value reached 69.7 billion US dollars as of 2020, illustrating its dominant position in the mobility market (Freiner, 2020). Unlike traditional taxis, Uber drivers are not limited by geographic boundaries when picking up passengers, allowing the platform to generate vast amounts of trip-related data (Cramer, 2016).

The rise of big data in the ride-hailing sector has made data analytics and visualisation essential. By using these tools, companies can identify patterns, detect emerging trends, and uncover customer behaviour insights that support better decision-making (Kadarla et al., 2023). For Uber, understanding when and where demand increases, such as peak hours or high-demand areas, can assist in allocating drivers more effectively and improving service delivery.

Given the highly competitive nature of the on-demand transport market (Pradhan, 2021), timely access to relevant operational data is not just beneficial but essential. Proper analysis of trip data can help bridge the supply and demand gap, streamline routes, and enhance overall customer satisfaction (Srinivas et al., 2021).

However, despite the abundance of data, there is limited research on how temporal and geographical patterns affect Uber’s operational efficiency. This lack of insight restricts Uber’s ability to respond dynamically to changing demand and to optimise driver allocation across different times and locations.

### 1.2 Main Theme of the Research

The main theme of this study is the analysis and visualisation of Uber trip data.

### 1.3 Research Questions

The research questions raised for this study include:

1. what are the existing literatures on data analysis, predictive modelling, and optimisation techniques used in the transportation and ride-hailing industries?

2. how can exploratory data analysis and preprocessing be used on the Uber trip dataset to ensure data quality for accurate analysis?

3. how can exploratory data analysis (EDA) be used to uncover temporal and geographic patterns in Uber’s operations?

4. how can predictive models such as time series forecasting, be used to identify future demand trends and patterns?

5. what optimisation techniques can be used to improve driver allocation and minimise operational inefficiency?

6. in what way can advanced interactive dashboard be used for storytelling and decision support?

7. what actionable recommendations can be provided for Uber’s decision-makers, through quantitative analysis and predictive insights?

### 1.4 Research Aim and Objectives

#### 1.4.1 Aim

The aim of the study is to gain insight of Uber trip dataset for storytelling and decision-making.

#### 1.4.2 Objectives

The objectives of the study are to:

1. research and review existing literature on data analysis, predictive modelling, and optimisation techniques used in the transportation and ride-hailing industries

2. explore and preprocess the Uber trip dataset to ensure data quality for accurate analysis.

3. conduct exploratory data analysis (EDA) to uncover temporal and geographic patterns in Uber’s operations

4. develop predictive models, such as time series forecasting, to identify future demand trends and patterns

5. implement optimisation techniques such as clustering and linear programming, to improve driver allocation and minimise operational inefficiency

6. build an advanced interactive dashboard using Microsoft Power BI and Python for storytelling and decision support

7. provide actionable recommendations for Uber’s decision-makers, supported by quantitative analysis and predictive insights

### 1.5 Significance of the Study

The insights gained from this analysis will be valuable for Uber or similar ride-hailing platforms in understanding how to better distribute their resources and improve service quality. By using the patterns found in the data, companies can optimise driver distribution, reduce customer wait times, and increase overall customer satisfaction. The interactive dashboard will also enable managers to explore the data themselves and make informed decisions.

### 1.6 Research Outline

This research is structured into six chapters. The first chapter introduced the study. It also showed the aims and objectives of the study, as well as the significance. The second chapter focuses on the relevant literature that centres around this study. The conceptual literature and empirical literature relating to the analysis and visualisation of Uber data will be discussed in this chapter. Also, the gaps in literature will be identified in this chapter. The third chapter is concerned with the methodology adopted for the study. The chapter will outline how the study will be conducted, including the data collection method, as well as the data analysis techniques. In chapter four, the outcomes of the study will be presented and discussed considering the objectives stated for the project. Chapter five will focus on the evaluation, while chapter six will contain the conclusions made from the study.

## Chapter 2: Literature Review

### 2.1 Introduction

This literature review aims to critically analyse existing literature on data analysis and visualisation. It will begin with the review of conceptual literature related to data analysis and visualisation. Theories that guide big data analysis and decision-making in organisations will be reviewed in this chapter. Past research works on data analysis and visualisation will also be examined. Additionally, the gaps identified in the body of literature reviewed in this chapter will be discussed. The gap identified is what this research aims to address.

### 2.2 Sharing Economy

Peer to peer markets, often known as the sharing economy, have become new ways for people to provide goods and services outside of traditional industries (Zervas et al., 2015). These platforms are based on the idea of making use of items or skills that are not used all the time (Belk, 2014). As Wallsten (2015) explains, when new types of services are created, they usually improve life for consumers. The sharing economy helps by connecting people who have unused resources with others who are willing to pay to use them. While services like hotels, taxis, and temporary jobs have been around for a long time, what makes the sharing economy different is the use of modern technology such as smartphones, GPS, online payments, identity checks, and rating systems. These tools make it easier and cheaper for ordinary people to offer services that were once only provided by formal companies (Wallsten, 2015).

Although the sharing economy is only about 20 years old, it has grown fast and is now a major part of the global economy (Luo, 2023). It allows small business owners and individuals to earn money from the things they already own, helping people who may not have a lot of money to start a business (Farhood, 2019). It also creates jobs for people who may not have gone to university or have many qualifications. For example, to drive for Uber, you just need a driver’s licence (Liu et al., 2018). Tumulty (2014) notes that these kinds of services work best in cities where there are enough people to support them. Importantly, sharing economy services are usually seen as extra options rather than full replacements for traditional businesses. Companies like Uber and Lyft are examples of how ride sharing has become part of the sharing economy (Sundararajan, 2016). Other platforms such as Airbnb and WeWork let people rent out rooms or office spaces for short periods. Even though there is no single definition of the sharing economy, it means using technology to make better use of resources by helping buyers and sellers find each other more easily and at a lower cost (Hahn and Metcalfe, 2017). As this sector grows, it has changed the way we think about part time jobs and trust in work done outside of formal settings. Supporters believe that rating and review systems help build trust between users and service providers. However, Elliott (2015) warns that these systems should not replace important rules and safety laws, especially in areas where people’s health or safety could be at risk.

#### 2.2.1 Ride-sharing System

Today, travellers have access to various transportation options when planning their journeys (Furuhata et al., 2013). Among these, ride sharing is increasingly seen as a practical approach to help reduce traffic congestion, air pollution, and the use of fossil fuels (Chan and Shaheen, 2012). Ride sharing involves a driver and one or more passengers using the same vehicle to split travel costs or, in some cases, to pay the driver directly using shared billing information (Mitropoulos et al., 2021). It usually includes carpooling or van pooling, where travellers join for the same or similar trips. Although carpooling was not common in the past, it has slightly increased in usage over the years, with around 10.7 percent of people using it since 2005 (US Census Bureau, 2004, 2005). There are also unique forms like casual carpooling (Chan and Shaheen, 2012). Ride sharing turns private vehicles, which might otherwise sit unused, into transport options like taxis, available when needed. While drivers do face costs such as fuel, maintenance, and car depreciation, many choose to drive for companies like Uber during times they would not otherwise be working, meaning their time has a low opportunity cost. Customers request a ride through a smartphone app, and nearby drivers respond to the request. The app stores the customer’s payment details, tracks the trip using GPS, and automatically charges the rider once the journey ends (Wallsten, 2015). One major development in ride sharing is the ability to respond to travel requests instantly, without needing passengers to book in advance. This on demand feature gives users confidence that they will still get a ride even if their travel plans change unexpectedly (Levofsky and Greenberg, 2001). To support this, some transport providers now use advanced ride sharing systems powered by mobile technology, especially smartphones with GPS. These tools help match riders with nearby drivers following a similar route. Such systems are already in use in certain travel corridors and by shared taxi and shuttle services. Although there is no single standard for managing ride sharing effectively, learning from past approaches is important to improve future systems (Furuhata et al., 2013).

### 2.3 Uber Technologies Inc.

Uber Technologies Inc., widely known as Uber, is a technology company established in 2009 by Travis Kalanick and Garrett Camp. It operates under a ride hailing business model, which connects drivers and passengers through a mobile application (Bashir et al., 2016; Chan and Shaheen, 2012). The success of this model inspired many other startups to adopt a similar approach, a trend often referred to as Uberification (Bashir et al., 2016). Uber officially launched its services in 2010 and, by 2020, had reached an estimated market value of 69.7 billion US dollars (Freiner, 2020). The company’s rapid global expansion is notable, having reached more than 900 cities across 84 countries in under a decade and facilitating over 14 million rides per day by 2018 (Uber, 2020). A key factor behind this success was Uber’s ability to bypass strict regulatory barriers that often-limited entry into transport markets (Wallsten, 2015). While customers welcomed the convenience of such services, established taxi companies, hotel providers, and some political groups resisted this new competition (Saitto, 2015). In contrast to traditional taxi drivers, Uber drivers are not limited to specific geographic zones. Research on UberX drivers in Chicago revealed that their operations were not tied to any one area, and they moved freely throughout the city during their shifts (Cramer and Krueger, 2016). The rise of Uber in Chicago also coincided with a reduction in common complaints about taxis, such as malfunctioning card machines, poor vehicle conditions, and unprofessional driver behaviour (Wallsten, 2015). The influence of Uber has been so widespread that it led to speculation about the possibility of on demand mobile services for every industry (Ascher, 2015). In recognition of its innovative impact, Uber was named Tech Company of the Year by USA Today in 2013 (Wolf, 2013).

### 2.4 Big Data

We currently live in a time when data flows continuously and globally into every aspect of our lives (Dargam et al., 2015). This massive and ongoing accumulation of information has led to the rise of what is known as big data (Chiroma et al., 2019). Big data refers to extremely large sets of data, along with the tools and technologies used to process them, that can give businesses a competitive edge by enhancing their overall performance (Kude et al., 2017). According to Goes (no date), big data involves vast amounts of observational information used to support decision making. Schroeck and Shockley (2012) further explain that big data includes real time data, nontraditional media formats, digital information from IT systems, and data from social media platforms. It consists of complex and large-scale data that must be analysed to reveal meaningful insights (Ahmed and Ismail, 2020). While big data opens valuable opportunities to discover patterns and hidden information, it also presents difficulties in managing and organising such vast amounts of information efficiently (Moradi, 2019; Kabalci and Ali, 2019). In the past, companies often deleted system logs after 90 days, not realising they were removing useful data that could provide important insights (Artasanchez and Joshi, 2020).

The main goal of big data is to turn raw data into useful knowledge that can benefit businesses and help them gain a strategic advantage (McAfee et al., 2012; Schroeck et al., 2012). Various studies have identified key features that set big data apart from traditional data (Akter et al., 2016; Alsadi et al., 2021; Kuo et al., 2023). It is essential that big data be gathered with a clear objective; data collected without a specific purpose may have little to no value later (Müller et al., 2016).

Moreover, this data must be well structured and analysed with suitable tools and techniques to ensure it is useful and capable of producing valuable insights (Mikalef et al., 2018).

#### 2.4.1 Characteristics of Big Data

The characteristics of big data (Figure 1) are the unique features that set it apart from traditional data. These characteristics are commonly known as the five Vs: volume, velocity, variety, veracity, and value (Artasanchez and Joshi, 2020; Shabbir and Gardezi, 2020; Zanjani et al., 2023). Initially, researchers focused on three main aspects volume, velocity, and variety as the core features of big data (Kauffman et al., 2012; Ylijoki and Porras, 2016; Rana et al., 2021; McAfee et al., 2012). Later, veracity and value were recognised as equally important (Dijcks, 2012; Vossen, 2014; Emani et al., 2015). Big data refers to large collections of semi structured and unstructured data that need to be analysed quickly and with advanced methods (Lampropoulos, 2023). Laney (2001) was among the first to explain big data through volume, velocity, and variety, highlighting volume and variety as particularly significant (Davenport and Patil, 2012; Hashem et al., 2015). Several studies also emphasise the importance of veracity and velocity in managing big data (Gandomi and Beulke, 2011). Despite its complexity, big data provides great value when it is stored, secured, and analysed (Chen and Zhang, 2014).

Many major internet companies such as Uber, Facebook, and Walmart use big data platforms to manage vast numbers of user requests, typically using clusters of affordable hardware systems (Gupta et al., 2015). Volume refers to the massive size of data that accumulates from various sources and is made up of many variables and countless observations (George et al., 2016). It captures the scale of data generated daily through mobile phones, social media, smart devices, and the Internet of Things (Chiheb et al., 2019). According to the International Data Corporation in 2011, the global amount of data produced and copied had reached 1.8 zettabytes (Mallappallil, 2020). Furthermore, the total data volume has been doubling every 40 months (Davenport, 2014). Velocity refers to how fast data is created and the need to process it rapidly. Beyond managing large amounts of data, organisations face the challenge of dealing with data that constantly grows and changes (Artasanchez and Joshi, 2020). Many smart devices operate in real time or close to real time, which means their data needs to be analysed at once. Velocity highlights the time sensitive nature of big data and the importance of using it quickly to benefit business operations (Zanjani et al., 2023). Real time data helps businesses make quicker and more informed decisions (Chiheb et al., 2019).

Variety focuses on the different forms in which data exists. This includes structured data like spreadsheets and databases, semi structured data such as XML files, and unstructured data including images, videos, voice recordings, and free text (Zanjani et al., 2022). Data collected from the same person or source can come in many different formats, which makes it harder to organise and analyse. Variety refers to this wide mix of data types, both structured and unstructured, used in big data systems (Chiheb et al., 2019).

Veracity refers to the quality, accuracy, and reliability of data (Chiroma et al., 2019). For any data driven system to be useful, the information must be trustworthy and correct. High quality data is essential for making sound decisions (Jeble, 2018). Data also needs to be available when needed and reflect the truth to add any real value (Dahdouh et al., 2020). Value represents the meaningful insights that can be gained through proper analysis of big data (Chiheb et al., 2019). Although data has potential value, it becomes useful only when relevant patterns and knowledge are extracted. Businesses must focus not just on collecting huge amounts of data, but on analysing the right data in ways that lead to useful results. With the right tools and statistical methods, organisations can unlock this value. Jeble et al. (2018) suggest that meaningful economic and social improvements can result from using the vast amounts of data now available.

![Figure 1: 5 Vs of Big Data (Dahdouh, et al., 2020)](figures/figure-01.webp)

*Figure 1: 5 Vs of Big Data (Dahdouh, et al., 2020)*

#### 2.4.2 Big Data Analytics

“Big data analytics pertains to this process of collecting, analyzing, and presenting insights from big data in a way that allows for the gaining of actionable insights, the creation of business value, and the establishment of a competitive advantage” (Mikalef et al., 2018; Wamba, 2020). To carry out this process effectively, organisations must have the right resources, skills, and capabilities in place (Alaskar et al., 2024).

Cao et al. (2015) define big data analytics as the process of identifying and acting on meaningful patterns within large datasets to support decision making. It involves using various tools to explore and understand data collected from both inside and outside the organisation (Shabbir and Gardezi, 2020).

McAfee and Brynjolfsson (2012) consider big data analytics an asset that many businesses now rely on to improve decision making. Analysts working in this field must have the skills to interpret data and generate meaningful insights (Davenport and Patil, 2012; Stubbs, 2014). Successful use of big data analytics depends on applying the right tools and methods to examine large datasets thoroughly (Cao et al., 2015). Analytics is a fast-growing area that helps businesses improve their outcomes (Kardala et al., 2023). According to business reports, companies like Airbnb, Amazon, and Netflix have experienced remarkable growth by using big data analytics (Shahbaz et al., 2020). The ability to analyse large volumes of data has become critical in both research and business environments (Zanjani et al., 2023). These data come from a wide range of sources, including online transactions, emails, videos, music, images, website clicks, logs, social media posts, search engines, medical files, and mobile phone applications (Nti et al., 2023).

In recent years, business leaders have become more aware of the benefits big data analytics can offer (Boutin and Clemens, 2017; Sagiroglu and Sinanc, 2013; Wang et al., 2016). Both public and private investment in this area has increased significantly, reaching billions of dollars worldwide (Gandomi and Haider, 2015; Rossino, 2015; Einav and Levin, 2014). Data analysis has long played a role in helping companies improve performance. Big data analytics is now seen as a powerful tool for business success (McAfee and Brynjolfsson, 2012; Goel et al., 2017). To use it effectively, organisations must develop the necessary expertise to manage complex data, draw meaning from it, and apply the insights in strategic ways (Davenport and Patil, 2012; Schoenherr and Speier Pero, 2015).

#### 2.4.3 Types of Big Data Analytics

Descriptive analytics involves analysing both historical and current data from various sources to provide an overview of the present situation. It helps identify trends and patterns to answer the question: What is happening now? This form of analysis recognises that big data often has historical significance and uses it to better understand the current state (Vitari and Raguseo, 2019).

Diagnostic analytics builds on descriptive data to explore the reasons behind past events or performance. It aims to answer the question: Why did it happen? By examining underlying causes and contributing factors, this type of analysis offers deeper insights into the past.

Predictive analytics, often viewed as a more advanced form of analysis, uses methods such as machine learning and deep learning to forecast possible future outcomes. It addresses the question: What is likely to happen? Predictive analytics relies on past data, patterns, and correlations between variables to make informed predictions about future events (Jeble et al., 2018). It recognises that data can serve both current and forward-looking purposes (Priya and Ranjith Kumar, 2015; Lee, 2017).

Prescriptive analytics goes a step further by using advanced techniques such as simulations, algorithms, and business rules to suggest specific actions that can lead to desired results. In business settings, it answers the question: What should be done? Prescriptive analytics acknowledges the importance of understanding the nature of data to make informed recommendations (Amankwah Amoah, 2016).

### 2.5 Decision-Making Theory

Herbert Simon’s decision-making model, introduced in 1979 (see Figure 2), serves as the foundation for many contemporary models of decision making and continues to be relevant today. Simon’s framework presents decision making as a process that can be either step by step or cyclical, allowing the decision maker to revisit earlier stages when necessary. The model consists of four key phases:

- Intelligence: This stage involves identifying a problem or opportunity and collecting the relevant information needed to understand it. It is a crucial and often time-consuming step, as the quality of the final decision depends heavily on the quality of the information gathered.
- Design: In this phase, several possible solutions to the identified problem or ways to seize the opportunity are developed. It requires thorough research and analysis of the available options.
- Choice: The alternatives generated in the design phase are evaluated, and the most option is selected for action.
- Implementation: The chosen solution is put into practice. If the outcome is not successful, the process may be repeated, either by returning to the intelligence stage or by revisiting the design and choice stages (Simon, 1979).

![Figure 2: Simon Decision-making Model (Pillay, K. and van der Merwe 2021)](figures/figure-02.webp)

*Figure 2: Simon Decision-making Model (Pillay, K. and van der Merwe 2021)*

Decision making refers to the process of selecting from different alternatives to achieve specific goals and objectives (Forman et al., 2001). According to Forman and colleagues, decision making plays a central role in all managerial activities. They emphasise that a strong and well-structured decision-making process is essential for business success, as it helps organisations build and sustain a competitive edge.

“The general aim of decision-making in the era of big data is to reduce large-scale problems to a scale that humans can comprehend and act upon. To this aim there are important challenges that must be addressed, information scalability, visual scalability, display scalability, human scalability, and software scalability” (Thomas & Cook, 2005). Big data analytics aims to “turn data into insights” for effective decision-making. “The insights extracted from big data have the potential to help organization making smarter and faster decisions that can make a real difference across various sectors. However, the business insight cannot be extracted automatically of mechanically applying the tools of big data. Instead, they are created from the collaboration between analysts and business managers in existing decision-making structures and processes, using data and analysis tools to discover new knowledge” (Sharma et al., 2014). As a result, organisations need to adjust their decision-making processes to take advantage of the opportunities provided by big data (2014). By applying advanced analytical methods, decision making can be significantly enhanced, allowing businesses to uncover valuable insights that might otherwise go unnoticed (Elgendy and Elragal, 2016).

### 2.6 Resource-Based Theory

The Resource Based View (RBV) argues that competitive advantage comes from the unique combination of resources that are valuable, limited in availability, and difficult for competitors to imitate (Barney et al., 1991). The RBV views a business as a collection of strategic resources and highlights the qualities and significance of these resources in explaining differences in performance across firms (Barney et al., 1991). Teng et al. (2022) highlight that the RBV is a useful framework for evaluating the strategic value of information technology resources. According to the RBV, a company’s ability to achieve innovative outcomes in the market is closely tied to its possession of valuable, rare, inimitable, and non-substitutable resources (Barney et al., 1991). While IT capabilities are often thought to be easily copied, Mikalef et al. (2020) suggest that the effective use and coordination of IT-related resources can still provide a competitive advantage, as supported by prior studies (Ravichandran et al., 2005). In support of this, Wade and Hulland (2004) found a clear relationship between firm-specific resources and sustained competitive advantage. Their research provides an important basis for examining how information systems resources influence overall business performance (Ravichandran et al., 2005; Teng et al., 2022). The RBV also encourages cross-disciplinary studies by offering a structure for comparing IT resources with other types of business assets (Liang et al., 2010). Chaudhuri et al. (2021) argue that using relevant data is essential to analytics success. When businesses apply this data effectively, it enhances innovation in both processes and products, thereby improving firm performance and long-term value creation (Vidgen et al., 2017). As a result, the RBV serves as a strong theoretical base for exploring big data analytics, since its focus is on identifying sources of lasting competitive advantage (Akter et al., 2016; Awan et al., 2021). Big data analytics involves identifying, storing, and analysing data resources, which contribute to building valuable intangible assets within organisations (Barney, 2001; Awan et al., 2021). While resource optimisation and resource bricolage focus on using existing resources more effectively to improve outcomes (Desa and Basu, 2013; Lu and Guo, 2018), both are important strategies for driving competitive performance in a big data environment. Since big data is considered a strategic asset, the RBV offers a clear framework for how organisations can invest in and manage it to generate business value (Vitari and Raguseo, 2019).

### 2.7 Empirical Review

Srinivas et al. (2021) conducted a study focused on analysing Uber data to predict cab pickup locations across New York City. The research used the K means clustering algorithm to define city regions and applied machine learning to identify demand hotspots. By plotting centroids generated by K means, the study forecasted pickup points and demonstrated how unsupervised learning algorithms can be used to match passengers with drivers, highlighting key principles in machine learning. Faghih et al. (2019) explored the use of spatiotemporal modelling to predict short term Uber demand. Their study compared one temporal model, the vector autoregressive (VAR) model, with two spatiotemporal models spatial temporal autoregressive (STAR) and a LASSO enhanced STAR model (LASSO STAR) across different time and spatial lag scenarios during both peak and off-peak hours. The results showed that spatial factors play an important role in predicting Uber demand, especially in urban areas like Manhattan. Shashank (2020) carried out an analysis of Uber and Lyft ride data to build a price prediction model aimed at helping users find the most affordable rides. Using Python, the study applied linear and logistic regression, incorporating weather data to improve accuracy. The model was fine tuned to enhance prediction performance beyond initial benchmarks. Pradhan et al. (2021) used PySpark to analyse Uber trip data and apply machine learning for storytelling and prediction. They examined daily, monthly, and annual pickup patterns in New York City and employed deep learning techniques to forecast the number of pickups. The findings indicated that pickups peaked in September and that time was a major factor influencing rider activity. In a 2021 study, Patil et al. analysed Uber pickup data from New York City using R programming and visualisation libraries such as ggplot2, lubridate, dplyr, and tidyr. The research focused on data visualisation and concluded that both time and location significantly influence customer travel behaviour. Kadarla et al. (2023) performed an end-to-end predictive analysis using Uber data, testing various machine learning algorithms including Decision Trees, Random Forest, and Gradient Boosting. The study found that all models effectively predicted Uber activity, with Decision Tree and Random Forest models producing similar levels of accuracy. Li (2023) studied factors influencing ride sharing willingness using data from the City of Chicago. The research employed Extreme Gradient Boosting (XGBoost) and SHAP (SHapley Additive Explanations) to interpret feature importance. The results revealed a strong pattern of preference for ride sharing during morning and evening peak hours and offered strategies to promote sustainable transport through shared mobility. In another study, Patil et al. (2023) investigated the factors affecting fare unpredictability in Uber rides. By analysing trip characteristics such as pickup and drop off locations, distance, time, and fare amounts, the research used regression and machine learning techniques. The study showed that surge pricing, time of day, and day of the week were major contributors to fare variability. It recommended that Uber consider additional factors like weather, traffic, and location to improve pricing models and profitability. Wallsten (2015) examined the competitive impact of ride sharing on the taxi industry using data from the New York City Taxi and Limousine Commission, complaint records from New York and Chicago, and Google Trends data on Uber popularity. The study found that reductions in taxi complaints often led to increased interest in Uber, suggesting that customers prefer switching providers to filing complaints.

### 2.8 Gaps in Literature

Despite the growing number of studies analysing and visualising Uber datasets, several areas are still unexplored. A significant gap is the lack of analysis about how Uber’s vast dataset impacts decision-making by key management. Researchers have yet to amplify actionable insights that could assist the ride-hailing company in formulating policies about trip density and business activities in cities. Additionally, there is a lack of focus on the trends in Uber trips over time, which is crucial for understanding whether there has been a surge or decline in trips across various periods. This project aims to fill these gaps by analysing and visualising data to examine how trip intensity affects business activities and to explore the trends in Uber trips by drivers. The study will generate a comprehensive report that gives valuable insights to key stakeholders for effective decision-making. Furthermore, many studies have confined themselves to using a specific tool throughout their analysis. As different data analytics tools shine in different areas, this study will explore various tools to deliver best results.

## Chapter 3: Methodology

### 3.1 Introduction

In this chapter, I will explain how I plan to develop this project. I will outline my chosen development methodology, tools, and technologies, as well as the challenges and ethical considerations involved in the process. I will follow a structured and data-driven approach to ensure clarity, consistency, and quality at every stage of the project.

### 3.2 Approach

Project Development Approach I have divided the project into two key phases:

1. Planning – I will define the project’s objectives, select a suitable dataset, and manage tasks using the Scrum methodology within the Agile Software Development Life Cycle (SDLC).

2. Execution – I will collect, clean, analyse, and visualise the data.

To carry out the data analysis, machine learning, and dashboard development, I will use Python, R, and Power BI. I chose the Agile SDLC because it enables rapid development with room for continuous improvement (Beck et al., 2001). I find the Scrum framework effective in helping me manage and track my tasks (Schwaber & Sutherland, 2017).

Since this is a data science project, I will rely on quantitative analysis using secondary data. This will allow me to work with an existing dataset and extract insights. This approach is commonly used in data science, as it enables large-scale data analysis without the need for costly and time-consuming data collection (Johnston, 2017).

### 3.3 Implementation

#### 3.3.1 SDLC

I have chosen to adopt the Agile methodology because it supports continuous feedback, improvement, and flexibility (Pressman, 2019). Compared to the Waterfall model, Agile allows me to adjust plans and methods throughout the project (Sommerville, 2020). This is particularly important due to the university’s deadlines and the potential need to adapt.

I will break the project down into three development phases, each consisting of several tasks to be completed during sprints:

1. Data Collection and Preprocessing

2. Data Analysis, Machine Learning Modelling, and Evaluation

3. Dashboard Development, Documentation, and Final Reporting

To check progress and manage time efficiently, I will create and follow a Gantt chart that highlights key deliverables and deadlines.

#### 3.3.2 Development Methodology (Scrum)

I will use the Scrum framework because it provides a structured yet flexible process. According to Schwaber and Sutherland (2017), Scrum helps in managing projects efficiently by dividing the work into short sprints and promoting adaptability.

Since I am working alone, I will take on all Scrum roles:

- Product Owner – I will define the project goals, set priorities, and ensure the quality of deliverables.
- Scrum Master – I will facilitate the workflow, ensure smooth progress, and solve any problems that arise.
- Development Team – I will handle the technical tasks, including data collection, data cleaning, analysis, modelling, and dashboard creation.

Scrum Workflow I will divide the project into sprints, each lasting one to two weeks. Every sprint will include the following steps:

1. Sprint Planning – I will outline the tasks I aim to complete.

2. Sprint Execution – I will carry out the planned tasks such as cleaning data or developing visualisations.

3. Daily Check-ins – I will review my progress and identify any obstacles.

4. Sprint Review – I will evaluate the outcomes of each sprint.

5. Sprint Retrospective – I will reflect on what went well and what can be improved for future sprints.

This workflow will help me stay organised and ensure consistent progress throughout the project.

#### 3.3.3 Dataset

For this project, I will use the Uber Pickup Dataset from Kaggle, which is publicly available under a Creative Commons license (Fivethirtyeight, 2019). The dataset includes pickup times and locations, which I will analyse to discover patterns and trends in Uber trips. Its structured format will allow me to visualise and interpret the data clearly. I chose this dataset because it provides reliable and useful information for understanding trip behaviour (Wickham & Grolemund, 2016).

#### 3.3.4 Data Analysis and Modelling

I will carry out the project in three main stages, aligned with the Scrum-based Agile SDLC. My goal is to explore patterns in Uber trip data and develop predictive models to support decision-making. I will use Python, R, and Power BI to prepare, analyse, model, and visualise the data.

Phase 1: Data Collection and Exploratory Data Analysis (EDA)

First, I will download the dataset from Kaggle and assess its quality (Provost & Fawcett, 2013). I will check for missing values, duplicates, and inconsistencies that may impact the reliability of my analysis.

I will perform EDA using:

- Python: I will use Pandas and NumPy for organising and transforming the dataset, and Matplotlib and Seaborn to visualise patterns.
- R: I will use packages like GGplot2 and Tidyverse for statistical visualisation and analysis (Wickham, 2016).

I will clean the dataset by removing duplicates, handling missing values, and correcting any errors that may affect model accuracy (Han, Kamber & Pei, 2011). I will also perform feature engineering, creating variables like trip duration, peak hours, and demand hotspots to enhance model performance (Chollet, 2018).

Phase 2: Machine Learning and Clustering Analysis In this phase, I will apply machine learning to discover trends and make predictions. I will use:

- Scikit-learn and XGBoost to build models that predict Uber trip demand and identify the factors influencing ride frequency (Pedregosa et al., 2011).
- K-Means clustering to identify high-demand locations by grouping pickup points based on frequency (Lloyd, 1982).

This will allow me to detect service demand hotspots and recommend better ride distribution strategies.

Phase 3: Dashboard Development and Reporting In the final stage, I will focus on presenting my results using visual tools:

- I will use Power BI and Folium to build maps, charts, and dashboards.
- I will integrate the cleaned dataset into Power BI to create interactive dashboards that display trip distribution, demand fluctuations, and high-traffic areas.

At the end of the project, I will prepare a final report summarising my findings, highlighting key trends, and providing recommendations for optimising Uber’s operations and enhancing customer experience.

#### 3.3.5 Tools and Technologies to Be Used

To complete this project, I will use the following tools:

Python (on Google Colab):

- Pandas, NumPy – Data wrangling
- Matplotlib, Seaborn – Visualisations
- Scikit-learn, XGBoost – Machine learning
- Folium – Interactive maps

R (on RStudio):

- GGplot2, Tidyverse – Data visualisation and cleaning
- Maps – Displaying geospatial data

Power BI:

- I will use it to develop an interactive dashboard using the cleaned dataset exported from Python.

#### 3.3.6 Model Evaluation Metrics

To evaluate the predictive performance of each machine learning model, metrics such as Mean Absolute Error (MAE), Root Mean Squared Error (RMSE), and R-squared (R²) were used. These metrics provide insights into the model’s accuracy and its ability to generalise to unseen data.

### 3.4 Research Approach

#### 3.4.1 Literature

There are two common research approaches: qualitative and quantitative. I will use a quantitative research approach for this project, as it is best suited for analysing numerical data and testing hypotheses (Sukamolson, 2007). This method allows me to generate insights that are objective and measurable.

While qualitative research is useful for interviews, observations, and text analysis (Creswell, 2009), my project focuses on numerical trends and patterns, making the quantitative approach more appropriate.

#### 3.4.2 Quantitative Approach Using Secondary Data

I will work with secondary data because it allows me to quickly access large datasets from reliable sources like Kaggle and government repositories (Taherdoost, 2022). This method is particularly effective for identifying patterns, testing hypotheses, and drawing conclusions based on objective measurements. To ensure accurate interpretation, I will thoroughly examine any documentation or data dictionaries provided (Sisira, 2022). By doing so, I will maintain the integrity of my analysis and draw valid conclusions aligned with the research goals.

### 3.5 Challenges and Limitations

#### 3.5.1 Implementation

Since Agile SDLC encourages frequent team collaboration, working alone may limit the full benefits of this methodology (Cockburn, 2001). Another challenge is estimating the time needed for each task, especially for model tuning, which can be unpredictable (Pressman, 2019; Goodfellow et al., 2016).

To overcome these challenges, I will use a variety of tools (Python, R, Power BI) to give myself enough flexibility and depth for a robust analysis.

#### 3.5.2 Research Approach

The Uber dataset I will use only covers New York City over a limited period. It does not reflect global Uber operations or include other major U.S. cities like Los Angeles or Houston. Additionally, it does not include data from European or African regions.

There may also be missing values in the dataset. I will handle these carefully, ensuring I use the right imputation techniques only after confirming the nature of the missingness (DeCarlo, 2018; Sisira, 2022).

Despite these limitations, using secondary data allows me to focus more on analysis, saving the time and cost needed for original data collection.

### 3.6 Ethical Considerations

I will use a publicly available dataset that has no personal information and is licensed for open use under the Creative Commons framework (Kaggle, 2020). This cuts any direct ethical risks about privacy or data ownership.

Still, I will ensure that the data is used responsibly. I will clearly explain how I processed and analysed the data, and I will avoid making exaggerated or misleading claims (Zook et al., 2017). My findings will be presented transparently, and the dataset will only be used for this academic project in line with its licensing terms.

## Chapter 4: Implementation

### 4.1 Secondary Data Analysis Outcomes:

#### 4.1.1 Purpose

In this chapter, I aim to analyse and visualise Uber trip data to support effective management decision-making. Using secondary data from Kaggle, the analysis will explore patterns in trip intensity and driver activity, along with temporal and geographical trends. By applying statistical and visualisation techniques, the chapter will generate insights to inform strategic planning, improve operational efficiency, and guide key stakeholder decisions.

#### 4.1.2 Relevance of the Secondary Data

##### 4.1.2.1 Origin of the Data

For this project, I used data sourced from Kaggle, a well-known platform for data science and machine learning. Since the data was obtained from an existing source, this means secondary data was used for the implementation. The dataset was originally hosted on Kaggle by the popular news outlet FiveThirtyEight (Fivethirtyeight, 2019). It has been applied in various areas, including spatiotemporal modelling (Faghih, 2019), explainable artificial intelligence, and end-to-end predictive modelling.

##### 4.1.2.2 Description of the Data

The trip datasets I used in this project fall into two categories. The first category consists of monthly trip data from April to September 2014 . The data is consistent across all months, with each dataset having the same columns. When combined, this category has a total of 4.53 million rows and 4 columns: Date/Time, Lat (Latitude), Lon (Longitude), and Base.

The second category includes FOIL data for January and February 2015, with 354 rows and 4 columns: date, dispatching_base_number, trips, and active_vehicles. Along with these datasets, a separate file containing base names was also provided.

Since the datasets in the first category are quite large, I downloaded them as a zipped file to reduce storage space significantly. The second dataset, being much smaller, was obtained as a CSV file. I used the Python data analysis library, Pandas, to efficiently load and process both datasets in the coding environment.

##### 4.1.2.3 Data Cleaning and Feature Engineering

Before performing exploratory data analysis, I appended the datasets where necessary. I then checked for missing values, updated the data with the base names corresponding to the provided base codes, and found no missing values. Unnecessary columns were removed, and new features were created to enhance the dataset.

Once the data was cleaned, I exported it from the Google Colab coding environment for dashboard reporting in Power BI. Some of the newly engineered features include: ▪ Month ▪ Day ▪ Quarter ▪ DayOfWeek ▪ WeekdayOrWeekend ▪ Season ▪ Hour ▪ Minute ▪ Second ▪ PeriodOfDay

#### 4.1.3 Presentation of Results

The results of the analysis I conducted are presented in tables and charts. I included code snippets as screenshots for better clarity, while the full code is provided in the appendix for reference.

![Figure 3: A Sample of the Raw Uber Trip Dataset](figures/figure-03.webp)

*Figure 3: A Sample of the Raw Uber Trip Dataset*

#### 4.1.3 Exploratory Data Analysis

In this section, I discuss the exploratory data analysis I conducted.

##### 4.1.3.1 Descriptive Statistics

I conducted descriptive statistics to examine the statistical properties of the features in the dataset. The results for the first category of data are presented in Figure 4.

On average, the latitude, longitude, month, day, quarter, hour, and minute were 40.74, -73.97, 7 months, 16 days, 3 quarters, 14 hours, and 29 minutes, respectively.

- The latitude ranged from 39.66° to 42.12°, while the longitude ranged from -74.93° to -72.07°.
- The month values ranged between 4 (April) and 9 (September).
- The day values spanned from 1 to 31 days.
- The quarter values ranged from 2 to 3.
- The hour values varied between 00 and 23.
- The minute values ranged from 0 to 59 minutes.

![Figure 4: Descriptive Statistics Result for Numeric Variables – First Data Category](figures/figure-04.webp)

*Figure 4: Descriptive Statistics Result for Numeric Variables – First Data Category*

In Figure 5, I performed descriptive statistics for string-type features in the first category of data. The analysis revealed that there were five unique base names, with Weiter being the most common. The dataset had seven unique days of the week, with Thursday occurring most often. Additionally, the weekday or weekend feature included two unique values, with the weekday being the most prominent. The season feature comprised three unique values, with Summer appearing most often, and the period of the day had four unique values, with evening as the most common.

![Figure 5: Descriptive Statistics Result for String Variables – First Data Category](figures/figure-05.webp)

*Figure 5: Descriptive Statistics Result for String Variables – First Data Category*

For the second data category (Uber foil dataset), the average values for key features were as follows:

- Active vehicles: 1,307
- Trips: 11,667
- Month: 1 month
- Day: 15 days
- Quarter: 1 quarter

The full descriptive statistics results are presented in Figure 6 and 7.

![Figure 6: Descriptive Statistics Result for Numeric Variables – Second Data Category](figures/figure-06.webp)

*Figure 6: Descriptive Statistics Result for Numeric Variables – Second Data Category*

![Figure 7: Descriptive Statistics Result for String Variables – Second Data Category](figures/figure-07.webp)

*Figure 7: Descriptive Statistics Result for String Variables – Second Data Category*

##### 4.1.3.2 Correlation Analysis

In Figure 8, correlation analysis measures the degree of association between two variables (Mun, 2014). The results of the correlation analysis showed a strong positive correlation between active vehicles and total trips, with a correlation coefficient of 0.98. This indicates that as the number of active vehicles increases, the total number of trips also increases significantly.

![Figure 8: Correlation Analysis Result](figures/figure-08.webp)

*Figure 8: Correlation Analysis Result*

The correlation is visually presented in Figure 9.

![Figure 9: Correlation Heat-map](figures/figure-09.webp)

*Figure 9: Correlation Heat-map*

##### 4.1.3.3 Univariate Analysis

In this section, I will discuss the univariate data analysis I conducted on the Uber trip datasets.

##### 4.1.3.3.1 Histograms

In Figure 10, the monthly trips had most of their values concentrated towards the later months, with a tail to the left, indicating a left-skewed pattern.

![Figure 10: Distribution of Monthly Trips](figures/figure-10.webp)

*Figure 10: Distribution of Monthly Trips*

Figure 11 shows that trips were spread fairly evenly across the days of the month, close to a uniform distribution. Day 31 is lower because only three of the six months have one.

![Figure 11: Distribution of Daily Trips](figures/figure-11.webp)

*Figure 11: Distribution of Daily Trips*

Hourly trips did not follow a normal distribution. As shown in Figure 12, there were two peaks, a smaller one at 7 am and the main one at 5 pm.

![Figure 12: Distribution of Hourly Trips](figures/figure-12.webp)

*Figure 12: Distribution of Hourly Trips*

The trips were spread evenly across the minutes of the hour, following a roughly uniform distribution, as shown in Figure 13.

![Figure 13: Distribution of Minute Trips](figures/figure-13.webp)

*Figure 13: Distribution of Minute Trips*

As shown in Figure 14, most values of longitude are concentrated on the left side of the distribution, with a long tail to the right. It is therefore right-skewed.

![Figure 14: Distribution of Longitude](figures/figure-14.webp)

*Figure 14: Distribution of Longitude*

In Figure 15, latitude values cluster tightly around the centre of the distribution. With only three bins, the chart cannot show whether they are normally distributed.

![Figure 15: Distribution of Latitude](figures/figure-15.webp)

*Figure 15: Distribution of Latitude*

##### 4.1.3.3.2 Boxplots

In Figure 16, the 25th percentile for active vehicles was around 300, while the 75th percentile was around 1,400. The median number of active vehicles was 1,077. There were a few unusually high values recorded on some days, indicating the presence of outliers.

![Figure 16: Boxplot of Active Vehicles](figures/figure-16.webp)

*Figure 16: Boxplot of Active Vehicles*

As shown in Figure 17, the 25th percentile for trips made was 2,400, while the 75th percentile was around 13,700. The median number of trips was 9,601. There were days when Uber recorded a significantly high number of trips.

![Figure 17: Boxplot of Trips](figures/figure-17.webp)

*Figure 17: Boxplot of Trips*

##### 4.1.3.3.3 Barplots

In Figure 18, the bar plot of trips by month shows a steady increase in trips over the months. April recorded the fewest trips, while September had the highest number of trips.

![Figure 18: Barplot of Monthly Trips](figures/figure-18.webp)

*Figure 18: Barplot of Monthly Trips*

In Figure 19, the third quarter of the year recorded a higher frequency of trips compared to the second quarter.

![Figure 19: Barplot of Quarterly Trips](figures/figure-19.webp)

*Figure 19: Barplot of Quarterly Trips*

In Figure 20, summer recorded the most trips, followed by spring. Fall had the fewest, but only because it has one month of data, September, the busiest month of all.

![Figure 20: Barplot of Trips each Season](figures/figure-20.webp)

*Figure 20: Barplot of Trips each Season*

As shown in Figure 21, the frequency of trips varied across different days. While some days recorded a high number of trips, others had fewer trips. There were instances where trip numbers spiked, while on other days, they declined.

![Figure 21: Barplot of Daily Trips](figures/figure-21.webp)

*Figure 21: Barplot of Daily Trips*

In Figure 22, more trips occurred on weekdays than on weekends. The number of trips on weekdays was more than double that of weekends.

![Figure 22: Barplot of Weekly Trips](figures/figure-22.webp)

*Figure 22: Barplot of Weekly Trips*

In Figure 23 and 24, trips were higher during the evening period compared to the earlier hours of the day. However, the number of trips declined slightly towards the later hours of the day.

![Figure 23: Barplot of Hourly Trips](figures/figure-23.webp)

*Figure 23: Barplot of Hourly Trips*

![Figure 24: Barplot of Trips Each Period of Day](figures/figure-24.webp)

*Figure 24: Barplot of Trips Each Period of Day*

In Figure 25, Weiter recorded the highest number of trips, followed by Hinter. Unter had the lowest number of trips.

![Figure 25: Countplot of Base Names](figures/figure-25.webp)

*Figure 25: Countplot of Base Names*

In Figure 26, each dispatching base has the same number of daily records, 59 each. This counts rows of data, not trips.

![Figure 26: Countplot of Dispatching Base Name](figures/figure-26.webp)

*Figure 26: Countplot of Dispatching Base Name*

##### 4.1.3.4 Bivariate Analysis

In Figure 27, the average number of active vehicles varied across bases. Unter recorded the lowest average, followed by Grun. The base with the highest average number of active vehicles was Danach-NY, with Weiter coming in a distant second.

![Figure 27: Boxplot of Active Vehicles and Base Names](figures/figure-27.webp)

*Figure 27: Boxplot of Active Vehicles and Base Names*

In Figure 28, Danach-NY recorded the highest average number of trips, followed in a distant second by Weiter. Unter had the lowest average trips, closely followed by Grun.

![Figure 28: Boxplot of Trips and Base Names](figures/figure-28.webp)

*Figure 28: Boxplot of Trips and Base Names*

In Figure 29, the scatter plot revealed a positive relationship between active vehicles and trips. A lower number of active vehicles corresponded to fewer trips, while a higher number of active vehicles resulted in more trips.

![Figure 29: Scatterplot of Active Vehicles and Trips](figures/figure-29.webp)

*Figure 29: Scatterplot of Active Vehicles and Trips*

As shown in Figure 30, the scatter plot shows no meaningful linear relationship between longitude and latitude (correlation 0.03). The shape reflects the geography of New York City and its surroundings.

![Figure 30: Scatterplot of Latitude and Longitude](figures/figure-30.webp)

*Figure 30: Scatterplot of Latitude and Longitude*

In Figure 31, the heatmap of hourly trips by day of the week showed that the busiest hours were in the evening, while the early hours of the day were less busy across all days. Trips were also more frequent on weekdays compared to weekends.

![Figure 31: Heat map of Hourly Trips by Days of the Week](figures/figure-31.webp)

*Figure 31: Heat map of Hourly Trips by Days of the Week*

The heatmap in Figure 32 showed that trips were more frequent on weekdays throughout the months. Additionally, the latter months recorded more trips than the earlier months, indicating a steady upward surge in Uber trips over time.

![Figure 32: Heatmap of Monthly Trips by Days of the Week](figures/figure-32.webp)

*Figure 32: Heatmap of Monthly Trips by Days of the Week*

### 4.2 Implementation Outcomes

#### 4.2.1 Geographical and Cluster Analysis

The heatmap in Figure 33 showed that areas like Midtown and Downtown Manhattan recorded a significant number of pickups, while locations such as Bronx and Brooklyn had fewer pickups.

![Figure 33: Heatmap of Uber Pickup Locations](figures/figure-33.webp)

*Figure 33: Heatmap of Uber Pickup Locations*

Figure 34 displays trips by base, with points drawn in random order. All bases cover similar areas. Counts show that Weiter (B02617) is the busiest, followed by Hinter (B02598).

![Figure 34: Uber Trips by Base](figures/figure-34.webp)

*Figure 34: Uber Trips by Base*

The scatter plot of the centroids in Figure 35 shows that most centroids are clustered closely together, except for one centroid that is noticeably distant from the others.

![Figure 35: Scatterplot of Centroids](figures/figure-35.webp)

*Figure 35: Scatterplot of Centroids*

In Figure 36, clustering analysis was performed to identify the most clustered areas for Uber pickups. The result grouped the pickups into five clusters based on their similarities. This analysis helps predict where the next pickup is likely to occur.

![Figure 36: Map showing Uber Pickup Clusters](figures/figure-36.webp)

*Figure 36: Map showing Uber Pickup Clusters*

#### 4.2.2 Machine Learning

##### 4.2.2.1 Data Preparation for Machine Learning

As shown in Figure 37, the trip dataset used for Machine Learning was split into train and test sets using an 80:20 ratio. 80% of the data was allocated for training, while 20% was reserved for testing. The training set was used to train the Machine Learning models, while the test set was used for prediction. Additionally, categorical and string features were encoded using the get_dummies function in Pandas to ensure proper model processing.

![Figure 37: Result of Data Split for Machine Learning Algorithms](figures/figure-37.webp)

*Figure 37: Result of Data Split for Machine Learning Algorithms*

##### 4.2.2.2 Machine Learning Results

For this study, I applied four Machine Learning algorithms to the Uber trip dataset and compared their results to determine which model best fits the data. The four models gave different predictions, shown beside the actual values in Figure 38 to Figure 41.

![Figure 38: Result of the Linear Regression Model Prediction](figures/figure-38.webp)

*Figure 38: Result of the Linear Regression Model Prediction*

![Figure 39: Result of the Decision Tree Regression Model Prediction](figures/figure-39.webp)

*Figure 39: Result of the Decision Tree Regression Model Prediction*

![Figure 40: Result of the Random Forest Regression Model Prediction](figures/figure-40.webp)

*Figure 40: Result of the Random Forest Regression Model Prediction*

![Figure 41: Result of the XGBoost Regression Model Prediction](figures/figure-41.webp)

*Figure 41: Result of the XGBoost Regression Model Prediction*

*Table 1: Machine Learning Algorithms Evaluation Metrics*

| Metric | Linear Regression | Decision Tree | Random Forest | XGBoost |
|---|---|---|---|---|
| R-squared | 0.98 | 0.95 | 0.98 | 0.98 |
| MAE | 1,041.93 | 1,684.62 | 964.84 | 925.05 |
| RMSE | 1,428.49 | 2,360.48 | 1,385.06 | 1,483.18 |
| MAPE | 19.7% | 16.1% | 9.0% | 7.9% |

According to the evaluation metrics presented in Table 1 above, four different metrics were used to assess the accuracy of the Machine Learning models applied to the Uber trip dataset.

1. R-squared (R²), which measures the proportion of variation in the target variable explained by the features, was 98%, 95%, 98%, and 98% for Linear Regression, Decision Tree, Random Forest, and XGBoost, respectively. This indicates that the Decision Tree had the lowest R-squared value among the models.

2. Mean Absolute Error (MAE), which represents the average absolute difference between actual and predicted values, was 1,041.93, 1,684.62, 964.84, and 925.05 for Linear Regression, Decision Tree, Random Forest, and XGBoost, respectively. XGBoost performed the best in terms of MAE.

3. Root Mean Squared Error (RMSE), which measures the root of the average squared error between actual and predicted values, was 1,428.49, 2,360.48, 1,385.06, and 1,483.18 for Linear Regression, Decision Tree, Random Forest, and XGBoost, respectively. Random Forest performed the best based on RMSE.

4. Mean Absolute Percentage Error (MAPE), which expresses the average error between actual and predicted values as a percentage, was 19.7%, 16.1%, 9.0%, and 7.9% for Linear Regression, Decision Tree, Random Forest, and XGBoost, respectively. XGBoost was the best model based on MAPE.

Overall, XGBoost outperformed all other models in fitting the Uber trip dataset, followed by Random Forest as the second-best performer. The Decision Tree algorithm had the weakest performance among the models.

### 4.3 Cleaned Data

Figure 42 shows the cleaned data exported from Google Colab. It shows additional features have been created and included in the data. This will be the source file for the dashboard that will be created in Microsoft Power BI.

![Figure 42: A Sample of the Cleaned Data](figures/figure-42.webp)

*Figure 42: A Sample of the Cleaned Data*

### 4.4 Conclusion

I conducted exploratory data analysis and advanced analysis on the Uber trip and pickup datasets to gain deeper insights. The distribution of key features was examined using histograms, while univariate and bivariate boxplots were used to visually explore specific properties of the datasets.

To identify patterns in the data, I applied heatmaps and clustering analysis. Additionally, Machine Learning algorithms were used to predict trip values and compare them with actual trip data.

The performance of the Machine Learning models was evaluated using R-squared (R²), Mean Absolute Error (MAE), Root Mean Squared Error (RMSE), and Mean Absolute Percentage Error (MAPE). These evaluation metrics helped find the best-performing models for predicting Uber trips.

## Chapter 5: Evaluation

### 5.1 Introduction

In this chapter, I present the interpretation of my data analysis results, reflect on the implementation, and evaluate the overall project process. I also revisit the original research questions and offer actionable recommendations based on insights gained from exploratory data analysis and predictive modelling.

### 5.2 Reflection on the Research Findings

For this project, I worked with Uber trip data spanning six months, from April to September. This dataset included base names, trip times, and the geographic coordinates of pickups. I also used a supplementary FOIL dataset, which contained information on the number of trips and active vehicles over a two-month period.

#### 5.2.1 Key Findings from the Uber Trip Analysis

From my analysis, I observed that Uber recorded over 4.5 million pickups. The data does not record trip length. The average pickup was at latitude 40.74° and longitude -73.97°.

In comparison, the FOIL dataset recorded 4.13 million trips over two months, an average of 11,667 daily trips and around 1,300 active vehicles per base. In the pickup data, Weiter had the highest number of trips, while Thursday was the busiest day of the week.

My correlation analysis showed a strong positive relationship between the number of trips and active vehicles, indicating that trip volume increased as vehicle availability grew.

#### 5.2.2 Trends and Patterns from the Analysis

My analysis revealed that September was the busiest month, followed by August, while April had the fewest trips. The steady increase in monthly trip volume suggests growing user trust in Uber services.

On a quarterly basis, Q3 (July to September) saw higher trip volumes than Q2 (April to June), aligning with typical seasonal patterns of increased summer demand.

Trips occurred more often on weekdays than weekends due to regular commuter patterns. Hourly data showed peak activity starting at 4 PM and gradually declining at night.

Weiter emerged as the most active location, while Unter had the lowest trip volume over the six-month period.

#### 5.2.3 Spatial and Correlation Analysis

Using scatter plots, I confirmed that as active vehicle counts increased, trip volumes also rose. The spatial analysis revealed that most trips occurred in a concentrated urban zone, with a few outliers scattered outside that core.

A heatmap of hourly trips further illustrated that demand peaked from 4 PM onward before tapering off at night.

These findings highlight the importance of demand forecasting, optimal driver allocation, and operational planning in ensuring efficiency in Uber’s ride-hailing service.

### 5.3 Evaluation of the Implementation

In the implementation phase, I performed clustering analysis and identified five unique trip location clusters. I visualised these clusters using Folium, a Python library that allowed me to create interactive geographic maps. This approach made it easier to identify potential high-demand zones.

To train my models, I split the dataset into training and testing sets using an 80:20 ratio with Scikit-learn’s train_test_split function. I tested multiple algorithms, including Linear Regression, Decision Tree, Random Forest, and XGBoost. XGBoost performed the best, followed closely by Random Forest.

#### 5.3.1 Power BI Dashboard Overview

I built an interactive dashboard in Power BI to showcase my key insights (see Figure 43). I placed important card visuals on the left side of the layout to highlight the following metrics:

- 6 unique dispatching bases were recorded
- 5 unique base stations were identified
- 4.13 million trips were completed in January and February 2015
- 463,000 active vehicle days (daily counts added together)
- 4.53 million pickups are charted, April to September 2014

I incorporated key analyses from earlier stages directly into the dashboard to give decision-makers an overview of performance and trends at a glance.

I used a minimalist colour scheme to avoid clutter and maintain focus on the most relevant data. I also added a month slicer, allowing users to explore specific periods of activity in more detail.

![Figure 43: Uber Trip Dashboard, as submitted (ignore the Trips Hours card)](figures/figure-43.webp)

*Figure 43: Uber Trip Dashboard, as submitted (ignore the Trips Hours card)*

### 5.4 Evaluation of the Project Objectives:

I developed this project to answer a series of targeted research questions. Below is a reflection on how I addressed each one:

1. What are the existing literatures on data analysis, predictive modelling, and optimisation techniques used in ride-hailing? I addressed this in Chapter 2 by reviewing scholarly studies that explored how data science techniques are applied to improve transportation systems and decision-making in the ride-hailing industry.

2. How can exploratory data analysis (EDA) and preprocessing improve data quality? I applied EDA techniques and preprocessing steps, including checking for missing values. A later check found 82,581 exact repeat rows, which were kept because some may be real trips.

3. How can EDA reveal temporal and geographic patterns in Uber operations? I used visualisations like line charts, scatter plots, and maps to uncover trends across time and space. These tools helped me identify the busiest days, peak hours, and high-density trip zones.

4. How can predictive models forecast future demand trends? I developed four models that predict a day's trips from active vehicles and base. XGBoost was the most effective overall. They do not forecast future months.

5. How can optimisation improve driver allocation and reduce inefficiencies? I used clustering techniques to group nearby pickup locations. This strategy supports more efficient driver assignment and reduces passenger wait times.

6. How can dashboards support storytelling and decision-making? I created an interactive Power BI dashboard that presents trip insights visually. It allows users to explore patterns in trip volume, vehicle activity, and cluster analysis dynamically.

7. What actionable recommendations can I offer to Uber’s decision-makers? Based on my findings, I recommend:

- Promoting underused locations through local events and campaigns
- Increasing driver availability in consistently high-demand zones
- Offering better incentives to attract and keep drivers

These recommendations are based on quantitative analysis and predictive modelling, and they are intended to improve operational performance.

## Chapter 6: Conclusion

### 6.1 Introduction

In this last chapter, I summarise my key findings, reflect on the challenges I encountered, share lessons learned, and propose areas for future research. I also discuss the wider implications of the study for Uber and the ride-hailing industry at large.

### 6.2 Summary of Key Findings

My analysis suggests that trust in Uber has grown steadily, as seen in the rising monthly trip volume. I also confirmed a direct relationship between the number of active vehicles and completed trips, highlighting the importance of maintaining an adequate fleet size.

The Power BI dashboard I developed was instrumental in visualising trends and making operational data easy to interpret. It helped highlight monthly and hourly patterns, aiding in resource planning and decision-making.

### 6.3 Project and Research Limitations

This project had several limitations. First, the dataset covered only a limited period of Uber’s operations in New York City, which restricted the scope of the analysis. It did not provide a global perspective, excluding key cities like Los Angeles, Houston, Boston, and international markets such as Europe and Africa where Uber also operates.

Another limitation was the lack of financial data such as operating costs, trip pricing, and driver earnings which could have enriched the analysis by offering insights into profitability and cost-efficiency. Including these variables would have enabled a more holistic view of Uber’s business model.

Lastly, the use of multiple analytical tools was necessary to meet the project’s objectives. Since no single tool could address all the requirements, I had to combine three different tools to effectively perform the analysis, modelling, and dashboard creation.

### 6.4 Lessons Learned

Throughout this project, I learnt:

1. The existing body of literature provides a solid foundation for understanding the evolution and operations of ride-hailing companies.

2. Comparing Uber with its competitors offered a broader understanding of the ride-hailing industry’s competitive landscape.

3. Big data analytics and predictive modelling are powerful tools for extracting actionable insights that can drive business growth and efficiency.

4. Data-driven decision-making helps businesses identify inefficiencies, forecast demand, and develop strategies for better performance.

### 6.5 Future Research and Recommendations

While this project provides valuable insights into Uber trip patterns within New York City, future work can expand its scope in several ways. First, incorporating datasets from multiple cities and over a longer period will allow for more generalisable insights and regional comparisons. Second, integrating additional variables such as weather conditions, surge pricing, traffic data, and customer ratings could improve model accuracy and provide deeper behavioural understanding. Lastly, deploying the predictive model through a real-time interactive dashboard or mobile app can enhance its practical value by helping managers optimise driver distribution and reduce wait times dynamically.

### 6.6 Greater Significance

This project has shown that with the right analytical tools and techniques, businesses can uncover meaningful insights from their data. Data is a critical asset for any company with ongoing operations, and this project underscores how organisations can use data to make smarter, more strategic decisions.

Through analytics, companies can:

- Gain deeper insights into their operations.
- Identify areas of growth and regions requiring improvement.
- Optimise resources, enhance service delivery, and elevate customer satisfaction.

This research highlights the transformative power of data-driven strategies in shaping the future of the transportation and ride-hailing industries.

## References

Ahmed, H., & Ismail, M. A. (2020). Towards a novel framework for automatic big data detection. IEEE Access, 8, pp. 186304-186322.

Akter, S., Wamba, S. F., Gunasekaran, A., Dubey, R., and Childe, S. J. (2016). How to improve firm performance using big data analytics capability and business strategy alignment? Int. J. Prod. Econ. 182, pp. 113–131, doi: 10.1016/j.ijpe.2016.08.018

Alaskar, T.H.; Alsadi, A.K.; Aloulou,W.J.; Ayadi, F.M. (2024). Big Data Analytics, Strategic Capabilities, and Innovation Performance: Mediation Approach of Organizational Ambidexterity. Sustainability, 16, (5111), pp. 17-20. Available at: https://doi.org/10.3390/su16125111

Alsadi, A.K.; Alaskar, T.H.; Mezghani, K. (2021). Adoption of big data analytics in supply chain management: Combining organizational factors with supply chain connectivity. Int. J. Inf. Syst. Supply Chain Manag. (IJISSCM), 14, pp. 88–107.

Alsheikh M.A., Niyato D., Lin S, Tan H-P, Han Z (2016) Mobile big data analytics using deep 583 learning and apache spark. IEEE Network, 30, pp. 22–29.

Amankwah-Amoah, J. (2016). “Global Business and Emerging Economies: Towards a New Perspective on the Effects of E-waste.” Technological Forecasting and Social Change, 105, pp. 20–26.

Artasanchez, A. and Joshi, P. (2020). Artificial intelligence with Python: Your complete guide to building intelligent apps using Python 3.x and Tensorflow 2. Mumbai: Packt Publishing

Ascher, B. (2015). Will there really be an Uber for everything? Available at http://techcrunch.com/2015/02/08/will-there-really-be-an-uber-for-everything/

Awan, U., Bhatti, S. H., Shamim, S., Khan, Z., Akhtar, P., and Balta, M. E. (2021). The role of big data analytics in manufacturing agility and performance: moderation–mediation analysis of organizational creativity and of the involvement of customers as data analysts. Br. J. Manage. 1– 21. doi: 10.1111/1467-8551.12549 Barney, J.B. (1991). Firm resources and sustained competitive advantage. J. Manag. 1991, 17, pp. 99–120. Barney, J. B. (2001). Resource-based theories of competitive advantage: a ten-year retrospective on the resource-based view. J. Manag. 27, 643–650. doi: 10.1177/ 014920630102700602

Bashir, M., Anish Y., & Rajesh V. (2016). Disruptive Business Model Innovation: How a Tech Firm is Changing the Traditional Taxi Service Industry. Indian Journal of Marketing, 46.4, pp. 49-59.

Beck, K., Beedle, M., Bennekum, A.V., Cockburn, A., Cunningham, W., Fowler, M., Grenning, J., Highsmith, J., Hunt, A., Jeffries, R., Kern, J., Marick, B., Martin, R.C., Mellor, S., Schwaber, K., Sutherland, J. and Thomas, D., 2001. Manifesto for Agile Software Development. Available at: https://agilemanifesto.org [Accessed 25 February 2025].

Belk, R. (2014). You are what you can access: sharing and collaborative consumption online. J. Bus. Res, 67, 1595e1600

Beulke D. Big data impacts data management: the 5 Vs of big data. (2011). http://daveb eulke .com/big-data-impacts-datam anage ment-the-five-vs-of-big-data.

Boutin X, Clemens G. Defining ‘Big Data’ in Antitrust. (2017).

Cao M, Chychyla R, Stewart T. Big Data analytics in financial statement audits. Account Horiz. 2015;29(2), pp.423-429.

Chan, N. D. and Shaheen, S. A. (2012) ‘Ridesharing in North America: Past, Present, and Future’, Transport Reviews, 32(1), pp. 93–112, doi: 10.1080/01441647.2011.621557. Available at https://www.tandfonline.com/doi/abs/10.1080/01441647.2011.621557

Chaudhuri, R.; Chatterjee, S.; Vrontis, D.; Thrassou (2021). Adoption of robust business analytics for product innovation and organizational performance: The mediating role of organizational data-driven culture. Ann. Oper. Res., pp. 1–35.

Chen C.P., Zhang C.Y. (2014) Data-intensive applications, challenges, techniques and technologies: a survey on Big Data. Inf Sci 275, pp. 314–347.

Chieb, F., Boumahdi, F., Bouarfa, H. A new model for integrating big data into phases of decision-making process, Procedia Computer Science, 151, pp. 636-642.

Chiroma, H., Hashem, I.A., Ali, U. (2019). A theoretical framework for big data analytics based on computational intelligent algorithms with the potential to reduce energy consumption. In: Green Energy and Technology, doi: 10.1007/978-3-319-69889-2_1

Cockburn, A., 2001. Agile Software Development: The Cooperative Game. 2nd ed. Boston: Addison-Wesley. Chollet, F., 2018. Deep learning with Python. 1st ed. Greenwich, CT: Manning Publications.

Corner, E.J. and Murray, E.J. and Brett, S.J. (2019). Qualitative, grounded theory exploration of patients’ experience of early mobilization, rehabilitation and recovery after critical illness. BMJ Open, 9, e026348, doi: https://doi.org/10.1136/bmjopen-2018-026348. Available at https://www.ncbi.nlm.nih.gov/pmc/articles/PMC6443050/

Cramer, Judd, and Alan B. Krueger. (2016). "Disruptive Change in the Taxi Business: The Case of Uber." American Economic Review, 106 (5), pp. 177–82, doi: 10.1257/aer.p20161002

Creswell, J.W. (2009). Research design: Qualitative, quantitative, and mixed methods approaches, Sage Publications Dahdouh, K, Dakkak, A., D., Oughdir, L., and Abdelali, I. (2020). Improving online education using big data technologies. In: The role of technology in education. Doi: 10.5772/intechopen.88463

Dargam, Fatima and Zaraté, Pascale and Ribeiro, Rita, and Liu, Shaofeng. The Role of Decision Making in the Big Data Era. (2015) In: 1 st EWG - DSS International Conference on Decision Support System Technology on Big Data Analytics for Decision Making (ICDSST 2015), 27 May 2015 - 29 May 2015(Belgrade, Serbia)

Davenport T.H, Patil D. (2012). Data scientist. Harvard Bus Rev., 90(10), pp. 70–76.

Davenport, T.H. (2014). How strategists use ‘big data’ to support internal business decisions, discovery and production’, Strategy & Leadership, 42 (4), pp. 45–50.

DeCarlo, M. (2018). Scientific Inquiry in Social Work, Open Work Education Desa, G., and Basu, S. (2013). Optimization or bricolage? overcoming resource constraints in global social entrepreneurship. Strateg. Entrep. J., 7, 26–49. doi: 10.1002/sej.1150

Diao, M., Kong, H., Zhao, J., (2021). Impacts of transportation network companies on urban mobility, Nat. Sustain., 4(6), pp. 494–500. Dijcks, J. P. (2012). Oracle: Big data for the enterprise. Oracle white paper, 16

Einav L, Levin J. Economics in the age of big data. Science. (2014), 346(6210), 1243089.

Emani, C.K., Cullot, N., Nicolle, C. (2015). Understandable big data: a survey. Computer science review 17, pp. 70–81.

Elliott, R. E. (2015). Sharing App or Regulation Hackney: Defining Uber Technologies, Inc. J. Corp. L., 41, 727.

Elgendy, N., & Elragal, A. (2016). Big data analytics in support of the decision-making process. Procedia Computer Science, 100(2016), pp. 1071–1084. https://doi.org/10.1016/j.procs.2016.09.251

Farhoodi, A. (2019). Welfare Estimation in Peer-to-Peer Markets with Heterogeneous Agents: The Case of Airbnb [D]. University of Illinois, 2019.

Faghih, S.S., Safikhani, A., Moghimi, B. and Kamga, C. (2019). Predicting Short-Term Uber Demand in New York City Using Spatiotemporal Modeling. Journal of Computing in Civil Engineering, 33(3), p.05019002

Ferraris, A., Mazzoleni, A., Devalle, A., and Couturier, J. (2019). Big data analytics capabilities and knowledge management: impact on firm performance. Manag. Decis., 57, pp. 1923–1936. doi: 10.1108/MD-07-2018-0825

Fivethirtyeight, (2019). Uber Pickups in New York City. Available at https://www.kaggle.com/datasets/fivethirtyeight/uber-pickups-in-new-york-city

Forman, E. H., Selly, M. A., et al. (2001). Introduction: Management decision-making today. World Scientific Book Chapters, pp. 1–14.

Freiner, L. (2020). Uber stock has its best day ever. Available at: https://www.cnbc.com/2020/02/07/uber-shares-rise-after-forecasting-an-earlier-target-for-profitability.html

Furuhata, M., Dessouky, M., Ordóñez, F., Brunet, M., Wang, X., and Koenig, S. (2013). Ridesharing: The state-of-the-art and future directions, Transportation Research Part B, 57, pp. 28-46. Gandomi A, Haider M. (2015). Beyond the hype: big data concepts, methods, and analytics. Int J Inf Manage., 35(2), pp. 137–44.

Gentile B. Top 5 myths about big data. ashable. Consultado el. (2012).

Goel P, Datta A, Mannan MS. (2017). Application of big data analytics in process safety and risk management. In: 2017 IEEE International conference on Big Data (Big Data). IEEE.

Goes PB. Editor’s comments: big data and IS research. MIS Q. 2014;38(3):3–8. George G, Osinga CE, Lavie D, Scott B (2016) Big data and data science methods for management research. Acad. of Manag J., 59 (5), pp. 1493-1507. Goodfellow, I., Bengio, Y. and Courville, A., 2016. Deep Learning. Cambridge, MA: MIT Press.

Grover, V. (2015). ‘Research Approach: An overview’, International Multidisciplinary Research Journal, 4(8), pp. 1-8. Available at www.aygrt.isrj.org

Gupta, M., and George, J. F. (2016). Toward the development of a big data analytics capability. Inf. Manag. 53, 1049–1064. doi: 10.1016/j.im.2016.07.004

Gupta A., Gupta S., Ge R., Zong Z. (2015). CRUSH: data collection and analysis framework for power capped data intensive computing. In: 2015 sixth international green computing conference and sustainable computing conference (IGSC), pp. 1–6.

Hahn, R. and Metcalfe, R. (2017). The ridesharing revolution: Survey and synthesis, pp. 1-20.

Han, J., Kamber, M. and Pei, J., 2011. Data mining: concepts and techniques. 3rd ed. Waltham, MA: Morgan Kaufmann.

Hashem IAT, et al. (2015). The rise of “big data” on cloud computing: review and open research issues. Inf Syst., 47, pp. 98–115.

Jeble, S., Kumari, S., Patil, Y. (2018). Roles of big data in decision making. Operations and Supply Chain Management, 11(1), pp. 36-44. Johnston, M.P., 2017. Secondary Data Analysis: A Method of which the Time Has Come. Qualitative and Quantitative Methods in Libraries (QQML), 3(1), pp.619-626.

Jonas, A. (2016). Share and share dislike: The rise of Uber and AirBNB and how New York should play nice, Journal of Law and Policy, 24(1), pp. 205-239.

Kabalcı, Y., & Ali, M. (2019, June). Energy Internet: A Novel Vision for Next-Generation Smart Grid Communications. In 2019 1st Global Power, Energy and Communication Conference (GPECOM) (pp. 96-100). IEEE. Kadarla, M.C., Murhty, V.N.L., Kalal, N., Kattasavugari, C.K. (2023). End-to-end Predictive Analysis on Uber’s Data, International Journal of Novel Research and Development (IJNRD), 8(3), pp. 91-97.

Kauffman, R. J., Srivastava, J., and Vayghan, J. (2012). Business and data analytics: new innovations for the management of e-commerce. Electron. Commer. Res. Appl. 11, 85–88. doi: 10.1016/j.elerap.2012.01.001

Kosoff, M. (2014). Here’s how to use Uber, the incredibly easy app that could change your life. Business Insider. Available at http://www.businessinsider.com/how-to-use-uber-2014-8

Kude T, Hoehle H, Sykes TA. (2017). Big data breaches and customer compensation strategies: personality traits and social influence as antecedents of perceived compensation. Int J. Oper Prod Manage., 37(1), pp. 56–74.

Kuo, S.Y. (2023). Improving innovation performance through learning capability and adaptive capability: The moderating role of big data analytics. Knowl. Manag. Res. Pract., pp. 1–13.

Lampropoulos, G. (2023). Artificial Intelligence, Big Data, and Machine Learning in Industry 4.0. In Encyclopedia of Data Science and Machine Learning (pp. 2101-2109). IGI Global.

Laney D. (2001). 3D data management: controlling data volume, velocity and variety. Stamford: META Group

Lee, C. K. H. 2017. A GA-Based Optimisation Model for Big Data Analytics Supporting Anticipatory Shipping in Retail 4.0, International Journal of Production Research, 55, pp. 593– 605.

Levofsky, A., Greenberg, A., (2001). Organized dynamic ride sharing: The potential environmental benefits and the opportunity for advancing the concept. In: Transportation Research Board Annual Meeting. No. 01-0577

Li, Z. (2023). Leveraging explainable AI and big trip data to understand factors influencing willingness to ridesharing, Travel Behaviour and Society, pp. 284-294. Liang, T.P.; You, J.J.; Liu, C.C. A resource-based perspective on information technology and firm performance: A meta-analysis. Ind. Manag. Data Syst. 2010, 110, pp. 1138–1158. Li, W., Pu, Z., Li, Y., Tu, M. (2021). How does ridesplitting reduce emissions from ridesourcing? A spatiotemporal analysis in Chengdu, China, Transport. Res. Part D Trans. Environ. 95, 102885 Liu, J., Xie, K., Ye, Q. & Jing, D. (2018). The impact of sharing economy on local employment: Evidence from Airbnb. In Proceedings of the 18th International Conference on Electronic Business (pp. 805-809). ICEB, Guilin, China, December 2-6.

Lloyd, S., 1982. Least squares quantisation in PCM. IEEE Transactions on Information Theory, 28(2), pp.129-137.

Lu, X. F., and Guo, H. (2018). The relationship among opportunity newness, resource combination and new firm performance. Bus. Manage. J. 40, pp. 44–57.

Luo, H. (2023). The rise of the sharing economy, BCP Business & Management, 44, pp. 94-98, doi: 10.54691/bcpbm.v44i.4798

Mallappallil, M., Sabu, J., Gruessner, A., & Salifu, M. (2020). A review of big data and medical research. SAGE open medicine, 8, 2050312120934839

Matthews, B. and Ross, L. (2010). Research Methods: A practical guide for the social sciences, Harlow, UK: Pearson Education, p. 45.

McAfee, A., Brynjolfsson, E., Davenport, T.H., Patil, D.J., Barton. (2012). Big Data: the management revolution: exploiting vast new flows of information can radically improve your company’s performance. But first you’ll have to change your decision-making culture’. Harvard Bus Rev., 90, pp. 60–68.

McKinney, W., 2017. Python for Data Analysis: Data Wrangling with Pandas, NumPy, and IPython. 2nd ed. Sebastopol, CA: O’Reilly Media.

Mikalef, P.; Pappas, I.; Krogstie, J.; Giannakos, M. (2018).Big data analytics capabilities: A systematic literature review and research agenda. Inf. Syst. E-Bus. Manag., 16, pp. 547–578.

Mikalef, P.; Krogstie, J.; Pappas, I.O.; Pavlou, P. (2020). Exploring the relationship between big data analytics capability and competitive performance: The mediating roles of dynamic and operational capabilities. Inf. Manag., 57, 103169

Mitropolous, L., Kortari, A., ayanfopoulou, G. (2021). A systematic literature review of ride-sharing platforms, user factors and barriers. European Transport Research Review, 13, pp. 1-22, doi: 10.1186/s12544-021-00522-1

Moradi, J., Shahinzadeh, H., Nafisi, H., Marzband, M., & Gharehpetian, G. B. (2019, December). Attributes of big data analytics for data-driven decision making in cyber-physical power systems. In 2020 14th international conference on protection and automation of power systems (IPAPS) (pp. 83-92). IEEE.

Moser, A. and Korstjens, I. (2018). Series: Practical guidance to qualitative research. Part 3: Sampling, data collection and analysis, European Journal of General Practice, 24, 9-18, doi: https://doi.org/10.1080/13814788.2017.1375091. Available at https://www.ncbi.nlm.nih.gov/pmc/articles/PMC5774281/ Müller, O.; Junglas, I.; Brocke, J.V.; Debortoli, S. (2016). Utilizing big data analytics for information systems research: Challenges, promises and guidelines. Eur. J. Inf. Syst., 25, pp. 289– 302.

Mun, J. (2014). Chapter 3 – A primer on quantitative risk analysis. In: Glantz, M., Kissel, R. (Eds.). Multi-asset modeling. Academic Press, San Diego, pp. 63-118, 10.1016/B978-0-12-401690-3.00003-2

Nti, I. K., Quarcoo, J. A., Aning, J., & Fosu, G. K. (2022). A minireview of machine learning in big data analytics: Applications, challenges, and prospects. Big Data Mining and Analytics, 5(2), pp. 81-97.

Omondi, E. (2020). Exploratory analysis of Uber pickups in NYC from April to September 2014. Available at https://medium.com/analytics-vidhya/exploratory-data-analysis-of-uber-pickups-in-nyc-from-april-to-september-2014-ec78d5a35f78

Oranga, J. and Matere, A. (2023). Qualitative Research: Essence, types and advantages, Open Access Library Journal, 10, doi: https://doi.org//10.4236//oalib.1111001 Patil, M., Kumari, V., Patil, A., Ahire, L., and Mandawkar, U. (2021). Uber data analysis using GGplot, Journal of Engineering Sciences, 12(7), pp. 336-339.

Patil, Y., Raskar, A., Singh, S., Shukla, A., Pawar, R. (2023). Uber data analysis. International Journal of Scientific Research & Engineering Trends, 9(3), pp. 529-535.

Paundra, J., van Dalen, J., Rook, L., and Ketter, W. (2020). Ridesharing platform entry effects on ownership-based consumption in Indonesia, Journal of Cleaner Production, 265, pp. 1-11, doi: https://doi.org/10.1016/j.jclepro.2020.121535

Pillay, K. & van der Merwe, A. (2021). Big data driven decision making model: A case of the South African banking sector, South African Computer Journal 33(2), pp. 55-71, https://doi.org/10.18489/sacj.v33i2.928 Pradhan, R., Mannepallli, K., Rajpoot, V. (2021). Analysing Uber trips using Pyspark, IOP Conference Series: Material Science and Engineering, doi:10.1088/1757-899X/1119/1/012013, pp. 1-9.

Pedregosa, F., Varoquaux, G., Gramfort, A., Michel, V., Thirion, B., Grisel, O., Blondel, M., Prettenhofer, P., Weiss, R., Dubourg, V. and Vanderplas, J., 2011. Scikit-learn: Machine Learning in Python. Journal of Machine Learning Research, 12, pp.2825-2830.

Pressman, R.S., 2019. Software Engineering: A Practitioner’s Approach. 9th ed. New York: McGraw-Hill.

Priya, M., & P. Ranjith Kumar. (2015). A Novel Intelligent Approach for Predicting Atherosclerotic Individuals from Big Data for Healthcare. International Journal of Production Research, 53, pp. 7517–7532.

Provost, F. and Fawcett, T., 2013. Data Science for Business: What You Need to Know about Data Mining and Data-Analytic Thinking. Sebastopol, CA: O’Reilly Media.

Rana, J., Gaur, L., Singh, G., Awan, U., and Rasheed, M. I. (2021). Reinforcing customer journey through artificial intelligence: a review and research agenda. Int. J. Emerg. Mark. Ahead-of-print, doi: 10.1108/IJOEM-08-2021 -1214

Ravichandran, T.; Lertwongsatien, C.; Lertwongsatien, C. Effect of information systems resources and capabilities on firm performance: A resource-based perspective. J. Manag. Inf. Syst. 2005, 21, 237–276.

Rossino A. (2015). Federal spending on cloud and Big Data are on the rise.

Sagiroglu S, Sinanc D. (2013). Big data: A review. In: 2013 international conference on collaboration technologies and systems (CTS). IEEE

Saitto, S. (2015). Inside big taxi’s dirty war with Uber: Meet the cab industry’s fiercest mudslingers, Bloomberg. Available at http://www.bloomberg.com/news/articles/2015-03-11/inside-big-taxi-s-dirty-war-with -uber

Saunders, M.N.K., Lewis, P. and Thornhill (2019). Research methods for Business students. 8th Edition, London: Pearson Schroeck, M.; Shockley, R.; Smart, J.; Romero-Morales, D.; Tufano, P. (2015). Analytics: The real-world use of big data. In How Innovative Organizations are Extracting Value from Uncertain Data. How Innovative Organizations are Extracting Value from Uncertain Data; IBM Institute for Business Value: New York, NY, USA

Schoenherr T, Speier-Pero C. (2015). Data science, predictive analytics, and big data in supply chain management: current state and future potential. J Bus Logist., 36(1), pp. 120–32. Schwaber, K. and Beedle, M., 2002. Agile Software Development with Scrum. Upper Saddle River, NJ: Prentice Hall.

Schwaber, K. and Sutherland, J., 2017. The Scrum Guide: The Definitive Guide to Scrum: The Rules of the Game. Available at: https://www.scrumguides.org [Accessed 25 February 2025].

Shahbaz, M., Gao, C., Zhai, L., Shahzad, F., and Arshad, M. R. (2020). Moderating effects of gender and resistance to change on the adoption of big data analytics in healthcare. Complexity, 13. doi: 10.1155/2020/2173765

Shabbir, M.Q. and Gardezi, S.B.W. (2020). Application of big data analytics and organizational performance: the mediatingrole of knowledge management practices, Journal of Big Data, 7(47), pp-1-17, doi: https://doi.org/10.1186/s40537-020-00317-6

Sharma, R., Mithas, S., Kankanhalli, A. (2014). Transforming decision-making processes: a research agenda for understanding the impact of business analytics on organisations

Shashank, H. (2020). Data analysis of Uber and Lyft Cab Services, International Journal of Interdisciplinary Innovative Research &Development (IJIIRD). 5(1), pp. 190-192.

Simon, H. (1979). Rational decision making in business organizations. The American Economic Review, 69(4), pp. 493–513.

Sisira, K.A. (2022). Researching with secondary data: A brief overview of possibilities and limitations from the viewpoint of social research, Munich Personal RePec Archive (MPRA), 112639, pp. 1-14. Available at https://mpra.ub.un-muenchen.de/112639/ Sommerville, I., 2020. Software Engineering. 10th ed. Harlow: Pearson Education.

Srinivas, R., Ankaryarkanmi, B., Krishna, R.S.B. (2021). Uber related data analysis using Machine Learning. Proceedings of the Fifth International Conference on Intelligent Computing and Control Systems (ICICCS)

Stubbs E. (2014). Big data, big innovation: enabling competitive differentiation through business analytics. Hoboken: Wiley

Sundararajan, A. (2016). The Sharing Economy: The End of Employment and the Rise of Crowd-Based Capitalism. Cambridge: MIT Press

Sulkamolson, S. (2007). Fundamentals of quantitative research. Language Institute, pp. 20.

Sun J, et al. (2015). Leverage RAF to find domain experts on research social network services: a big data analytics methodology with MapReduce framework. Int J Prod Econ. 165, pp. 185–93.

US Census Bureau. (2005). Commuting characteristics by Sex. 2005 American Community Survey 1-Year Estimates (Washington, DC: US Census Bureau). Available at: https://data.census.gov/table/ACSST1Y2021.S0801?q=S0801:%20COMMUTING%20CHA RACTERISTICS%20BY%20SEX

Taherdoost, H. (2022). ‘What are different research approaches? Comprehensive review of qualitative, quantitative, and mixed method research, their applications, types and limitations’, Journal of Management Sciences & Engineering Research, 5(1), pp. 53-63, doi: https://doi.org/10.30564/jmser.v5il.4538

Teng, T., Tsinopoulos, C., & Tse, Y.K. (2022). IS capabilities, supply chain collaboration and quality performance in services: The moderating effect of environmental dynamism. Ind. Manag. Data Syst., 122, pp. 1592–1619.

Thomas, J., Cook, K. (2015). Illuminating the Path: Research and Development Agenda for Visual Analytics. IEEE-Press

Tumulty, R. (2014). Ours Is Better Than Yours. Alternatives Journal, 40(2), pp. 18–22. Availablle at, from: http://www.alternativesjournal.ca/science-and-solutions/ours-better-yours

Uber. (2020). Uber cities. Available at https://www.uber.com/global/en/cities/

Vidgen, R.; Shaw, S.; Grant, D.B. (2017). Management challenges in creating value from business analytics. European J. Oper. Res., 261, pp. 626–639

Vitari, C. & Raguseo, E. (2019): Big data analytics business value and firm performance: linking with environmental context, International Journal of Production Research, 58(18), pp. 5456-5476, doi: 10.1080/00207543.2019.1660822. Avalaible at https://www.tandfonline.com/doi/abs/10.1080/00207543.2019.1660822

Vossen, G. (2014). Big data as the new enabler in business and other intelligence. Vietnam Journal of Computer Science 1, pp. 3–14

Wallsten, S. (2015). The Competitive Effects of the Sharing Economy: How is Uber Changing Taxis? Technology Policy Institute, pp. 1-21

Wade, M.; Hulland, J. (2004). The resource-based view and information systems research: Review, extension, and suggestions for future research. MIS Q., 28, pp. 107–142.

Wamba, S.F., Dubey, R., Gunasekaran, A.& Akter, S. (2020). The performance effects of big data analytics and supply chain ambidexterity: The moderating effect of environmental dynamism. Int. J. Prod. Econ., 222, 107498

Wang G, et al. (2016). Big data analytics in logistics and supply chain management: certain investigations for research and applications. Int J Prod Econ, 176, pp. 98–110. Wessel, M. (2014). Making sense of Uber’s $40 billion Valuation. Havard Business Review. Available at hhtps://hbr.org/2014/12/making-sense-of-uber-40-billion-valuation

Wickham, H., 2016. ggplot2: Elegant Graphics for Data Analysis. 2nd ed. New York: Springer. Wickham, H. and Grolemund, G., 2016. R for Data Science: Import, Tidy, Transform, Visualize, and Model Data. Sebastopol, CA: O’Reilly Media.

Wolf, M. (2013). The tech company of the year is Uber. USA Today. Available at: http://www.usatoday.com/story/money/columnist/wolff/2013/12/22/the-success-of-app-based-carservice-uber/4141669/

Ylijoki, O., & Porras, J., (2016). Perspectives to definition of big data: a mapping study and discussion. Journal of Innovation Management 4, pp. 69–91.

Zanjani, S. M., Zanjani, S. H., Shahinzadeh, H., Rezaei, Z., Kaviani-Baghbaderani, B., & Moradi, J. (2022). Big Data Analytics in IoT with the Approach of Storage and Processing in Blockchain. In 2022 6th Iranian Conference on Advances in Enterprise Architecture (ICAEA), pp. 1-6. IEEE.

Zanjani, S. M. Kabalci, Y., Shahinzadeh, H., Kabalci, E. (2023). An overview of big data concepts, methods, and analytics: Challenges, issues, and opportunities. doi: 0.1109/GPECOM58364.2023.10175760.

Zervas, G., Prosperio, D., and Byers, J.W. (2015). The rise of the sharing economy: Estimating the impact of Airbnb on the hotel industry, 54(5), doi: https://doi.org/10.1509/jmr.15.0204

Zook, M., Barocas, S., Boyd, D., Crawford, K., Keller, E., Gangadharan, S.P., Goodman, A., Hollander, R., Koenig, B.A., Metcalf, J. and Narayanan, A., 2017. Ten simple rules for responsible big data research. PLOS Computational Biology, 13(3), p.e1005399.

## Appendix A – Initial Project Proposal

**Project:** CN6000 proposal form  
**Programme:** BSc Computing for Business (with Foundation year)  
**Year:** 2024  
**Proposed title:** Uber Data Analysis and Visualisation

**Proposed Aim:** The aim of this project is to gain insights from Uber’s trip data through data analysis and visualisation, helping to improve decision-making processes within the company. By analysing patterns, trends, and key metrics from Uber’s publicly available dataset, this project will offer a clear understanding of peak demand times, operational intensity, and areas of high activity, while presenting the results through interactive visualisations for ease of exploration.

**Proposed Objectives:** By the end of this project, I will be able:

1. To research and review existing literature on Uber’s data analysis methods and tools.

2. To explore the Uber trip dataset and perform exploratory data analysis (EDA).

3. To clean and preprocess the dataset, ensuring data quality for accurate analysis.

4. To analyse Uber’s operations using quantitative techniques to understand patterns and trends.

5. To create interactive visualisations using Python and Microsoft Power BI for storytelling and reporting.

6. To evaluate Uber’s operational efficiency based on the analysis results.

7. To reflect on the findings and provide actionable recommendations for Uber’s decision-makers.

**Draft of Rationale:** This project needs to be undertaken to provide Uber with valuable insights into its operations. As a major player in the ride-hailing industry, Uber generates a vast amount of data from its daily operations, but turning this raw data into actionable insights requires robust analysis and visualisation. This project will help identify operational patterns, such as peak demand times and high-activity areas, that could guide Uber in optimising its services, improving customer satisfaction, and enhancing overall efficiency. The interactive visualisation will also offer managers and decision-makers an easy way to explore key data points and make data-driven decisions.

**Facilities required:** To successfully implement the solution, I will need the following resources:

- Access to the Uber trip dataset, publicly available on Kaggle.

- Python programming environment with necessary libraries (e.g., Pandas, Matplotlib, Seaborn, Plotly).
- R programming environment with relevant visualisation packages (e.g., GGplot2, Tidyverse).
- Microsoft Power BI for interactive dashboard creation and storytelling.
- Google Colab as a platform for conducting Python-based analyses.
- Access to RStudio for running R-based analysis.
- Internet access for referencing, research, and data sourcing.

**Supervisor:** Kiran Petal

## Appendix B – Final Project Proposal

**Project:** CN6000 proposal form  
**Programme:** BSc Computing for Business (with Foundation year)  
**Year:** 2024  
**Proposed title:** Uber Data Analysis and Visualisation

**Proposed Aim:** The aim of this project is to utilise Uber’s trip data to conduct advanced data analysis, including predictive modelling and optimisation techniques, to enhance decision-making and operational efficiency. By analysing temporal and spatial patterns, forecasting demand trends, and identifying areas of inefficiency, the project looks to offer actionable insights and develop strategies for improved driver allocation, reduced waiting times, and optimised resource utilisation. Results will be presented through advanced interactive visualisations to facilitate strategic planning and ease of exploration.

**Proposed Objectives:** By the end of this project, I will be able:

1. To research and review existing literature on data analysis, predictive modelling, and optimisation techniques in the transportation and ride-hailing sectors.

2. To explore and preprocess the Uber trip dataset to ensure data quality and accuracy for analysis.

3. To perform exploratory data analysis (EDA) to uncover temporal and geographic patterns in Uber’s operations.

4. To analyse Uber’s operations by developing predictive models, such as time-series forecasting, to identify future demand trends and patterns.

5. To implement optimisation techniques, such as clustering and linear programming, to improve driver allocation and reduce inefficiencies in Uber’s operations.

6. To evaluate the outcomes of predictive models and optimisation techniques by building an advanced interactive dashboard using Microsoft Power BI and Python for storytelling, decision support, and scenario simulation.

7. To reflect on the findings and provide actionable recommendations for Uber’s decision-makers, supported by quantitative analysis, predictive insights, and operational strategies.

**Draft of Rationale:** This project needs to be undertaken to provide Uber with valuable insights into its operations. As a major player in the ride-hailing industry, Uber generates a vast amount of data from its daily operations, but turning this raw data into actionable insights requires robust analysis and visualisation. This project will help identify operational patterns, such as peak demand times and high-activity areas, that could guide Uber in optimising its services, improving customer satisfaction, and enhancing overall efficiency. The interactive visualisation will also offer managers and decision-makers an easy way to explore key data points and make data-driven decisions.

**Facilities required:** To successfully implement the solution, I will need the following resources:

- Access to the Uber trip dataset, publicly available on Kaggle.
- Python programming environment with necessary libraries (e.g., Pandas, Matplotlib, Seaborn, Plotly).
- R programming environment with relevant visualisation packages (e.g., GGplot2, Tidyverse).
- Microsoft Power BI for interactive dashboard creation and storytelling.
- Google Colab as a platform for conducting Python-based analyses.
- Access to RStudio for running R-based analysis.
- Internet access for referencing, research, and data sourcing.

**Supervisor:** Kiran Petal

## Appendix C – Source Code

The full code is in this project: [`uber_analysis.ipynb`](uber_analysis.ipynb) ([open it in Google Colab](https://colab.research.google.com/github/chubaogugua/uber-trips-analysis-nyc/blob/main/uber_analysis.ipynb)) and [`pickup_map.R`](pickup_map.R). Every result in this edition comes from the notebook.

## Appendix D – Uber Data Project Scrum Board on Trello

![Uber data project Scrum board on Trello](figures/appendix-d-trello.webp)

## Appendix E – Gantt Chart

![Gantt chart, part 1](figures/appendix-e-gantt-1.webp)

![Gantt chart, part 2](figures/appendix-e-gantt-2.webp)
