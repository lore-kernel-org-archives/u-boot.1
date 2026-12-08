Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 205AE606A336
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 06:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HXzL5uzG;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=nImxyMCf
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EA5CB6061C;
	Tue,  8 Dec 2026 06:14:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IJ-FtBGVZZTN; Tue,  8 Dec 2026 06:14:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 394B66067C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796710447;
	b=odKckbOfMGRAd+t5yzS/CjtNnU7aAFYFQY+FDVhbhGqpEiRVWw5mFBiixoOBia5+sfBy
	 IPp9zH6IS2wwFSFPLNal9zWZJlBT14M+n8g87iVgJfuUlWfpkO0LqXfMDGFu4WS5IZo1C
	 tzFbRjwIrAR0G0RNKbUhZPwNipeHLaX8gkSyn45v9SmpySnsJgbre8nfAira+gNmlEWp5
	 ODn4N0v+ouvydnKOHIIspFcc0qcrdyPlagDfD7X7z0vwfcujMgtAIHymV19ehpEHUZrGv
	 lsZWyNMQt9R6XgCb2E7Iqzmkjf7c9JT15vgk2OlWQSuLp2i0P8LQdCjQJlYnC1dea4Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796710447;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=iMNry+FlJ1UI5ZY7diRvMwacVfvT7JDT0L8EMul8V7Q=;
	b=KujBMon0wdeOZG++yUgcnY0mnKzSl3NA9dJ0KgnZjNDDGQgWm7auLrdpT3UkCg3+C9V0
	 edJqGNI0qSBX9GD4iL+AE9kXtYbiTenOY/sLaEIdwM4Rt066LJEKpUPP+1zE+xt0YiAZu
	 +SPOMMk1dLAP09ivlg99x8QRcf451uptqVBEz+nwUHkht7ch+0FvnkqVfpGdX7nmPpVUa
	 Kx7uU6D1jzQ6rreVLsmywYZHcQdT8/uGvHWr9Ld47UIyJ+e+MK1afsvlRRH5Hc4sXSRCM
	 ZdHS8oOfg3FWUY5wP5wYRMPuhDmo3xlnIOPdEfWT3gsho369yc5J2uN+SGzsTqIILZQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796710447;
	bh=iMNry+FlJ1UI5ZY7diRvMwacVfvT7JDT0L8EMul8V7Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HXzL5uzGcS0Pbj6BtcMTa98E7sJq61bQdqekWcTWonNe68AMjKz3qjt86053cBnWP
	 0v1pKS2YyfsCbAv/FlSsCMj16B3mjCMI9QIfKKi9ibMYWmRvMXAgg13V4fOaAyF4nG
	 nw3LO/GoYGvwVfHWTc6iB7L9w65YT9Grp9QG5+w4oZYKuYDaVCThh9k56UyCBkVUc/
	 IeO52FevCCq65dRqF1nBHK2cRfSwhwRwswisHpaN5y1ePndtrEQgprdEsaGlPzVtrh
	 phr8u4lMed60p6t6vxfxVouA2CJWFj/SJCClVAQWD/B6oKxcRVuml6Hd0BrnCI8ZZS
	 JjK2saFagt3Ww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 394B66067C;
	Tue,  8 Dec 2026 06:14:07 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 86F852FF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 06:14:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6CF3C80F1F
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 06:14:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u1NxN7reE7tQ for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 06:14:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AED1D80F46
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c001::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c001::5;
 helo=byapr05cu005.outbound.protection.outlook.com;
 envelope-from=alif.zakuan.yuslaimi@altera.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256
 header.s=selector2 header.b=nImxyMCf
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazlp170100005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c001::5])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AED1D80F46
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 06:14:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iMNry+FlJ1UI5ZY7diRvMwacVfvT7JDT0L8EMul8V7Q=;
 b=nImxyMCfPj6LBb50xNPC2toVlrgp/xqLQ8iCYPbRNSvRdpdugJvwx0Bd7QhxzvMuCII0oG0tKOoQWXeeuOqGL9Ejuaj8BECpw7SLHlOz1ampFZP78t8nthM/7avlk6Aa7NPztXbMlRawOrVnl+C31txx3O3yXlHDoO58XSLX/Uvb4KnI88iEmnpHEz3rUJhRgsA8QACpYvlZG1eAZDR+eEgeu+og/dWmjINk8xyJdFPh7UWwsnNiJW28cUFh+4y2UFZcmzdC+sQW3S/wYAJ8frSLbnPh6/9Q12kt/TAyQIC94HsKUv++SkugXgREGrZ2bEG0FdbMyHtO0UZy/R6BaA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from PH7PR03MB7063.namprd03.prod.outlook.com (2603:10b6:510:2a4::6)
 by PH0PR03MB7084.namprd03.prod.outlook.com (2603:10b6:510:29e::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 06:13:59 +0000
Received: from PH7PR03MB7063.namprd03.prod.outlook.com
 ([fe80::f6cf:4203:1cbc:cd21]) by PH7PR03MB7063.namprd03.prod.outlook.com
 ([fe80::f6cf:4203:1cbc:cd21%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 06:13:59 +0000
From: alif.zakuan.yuslaimi@altera.com
To: U-Boot Mailing List <u-boot@lists.u-boot-project.org>
Cc: Dinh Nguyen <dinguyen@kernel.org>,
 Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>, Tom Rini <trini@konsulko.com>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
Subject: [PATCH 1/2] MAINTAINERS: stratix10-socdk: add myself as maintainer
Date: Tue,  8 Dec 2026 14:13:42 +0800
Message-ID: <20261208061343.27725-2-alif.zakuan.yuslaimi@altera.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261208061343.27725-1-alif.zakuan.yuslaimi@altera.com>
References: <20261208061343.27725-1-alif.zakuan.yuslaimi@altera.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR04CA0023.namprd04.prod.outlook.com
 (2603:10b6:a03:1d0::33) To PH7PR03MB7063.namprd03.prod.outlook.com
 (2603:10b6:510:2a4::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR03MB7063:EE_|PH0PR03MB7084:EE_
X-MS-Office365-Filtering-Correlation-Id: eea201ac-d1dd-4905-71c9-08df54f272de
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|1800799024|366016|11063799006|261009223027099003|55112099003|18002099003|22082099003|10067099003|261028144727099003|56012099006|261102123227099003|261021121427099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: cn7FiGmlOSQDavMg3jPgctY1IG8OrW98izbz2ilXPRnKQBBQK8g3k6uukBM4ONpQQjXcHiMXeDdFkn1LCbuv93Ex2ynhy66YThDw28xHYflMbazAbKnT7J5EvFVvZn8xQlCb5nkmaIV8jEC9THV6ulDGB75tJLTLUrm34JfUGhRjTeiBGvMt6xQSwTc4KhBBr7TISLWPmkGY92eU4fFwbQ6cQsWU2f/qwiXyjckQ6Oshgt57FCP0EQghpu5vIHe9OjZxcMfWYH4/2FuTN/I4Bb7/vjQeDmW/wvzUozdk+K8iOfQtUqW7q244BGh1aizOfy9WBQ32Hi3Lk6k3VehGxtF/ta3Om1wep8Tsq09djC4DxzL9pySZ9GPbDcM2yzR+RiWbRxn+DHPylgl4DDEEIHdUycESpIa40PeBayTNuIDgONYuLJDlczLb+a+O3VAl104Lcjh5guslSldrxsevpZ+u0GWo2hlNYIBUckS+pUM5dTeHnuBuF0FSRssZ2nWCwHmD7TgbMJWxuu1mSTW874k/AAf2Zdq4C4v3WoyPg7YD6yTPDnU3IrfWeVrFP0A53YsBN8K0FZpk/wqhe4Lr4xmeTapgxitP0xbLA/fBd0MRbSoyhRNP9A1S/fv98rXRzBG6+Ej+oVE6je36zIUoHuwR55+ZMKrukzqlgNN6LZg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR03MB7063.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(11063799006)(261009223027099003)(55112099003)(18002099003)(22082099003)(10067099003)(261028144727099003)(56012099006)(261102123227099003)(261021121427099003)(261026140227099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?p8U+euuNQEcXDUgrf5Ax8EfRxjgrrQMgPXETr7JLfHM7MnbRnbUt3Gc8MwAO?=
 =?us-ascii?Q?UZI99vcBSiiHBSjzo7INvDsZugKffzkEWOxtsojILKMyR7GGDNS5Rwv4QXho?=
 =?us-ascii?Q?0DFt97wH1AuaPgW/Flx5aX0r/6TaioACmo1hu4a5od28oY+Zn/RZfR5PjVwL?=
 =?us-ascii?Q?yWj86o/zjOte5QcSeqUowVC50E23T7HZWGO+fEXp1EPOHMuUfrDMomcipQvV?=
 =?us-ascii?Q?DZJC40if1bnYbUXmQOWsvswFhcF/aUicqZbB48oZG83eOKB4cSapW6yV2ve7?=
 =?us-ascii?Q?js3+YpwUdHbqjA5/gRnOIhh+LyROFSy2TKUNAl77N94D5W/YzuZpy3v/M4bq?=
 =?us-ascii?Q?j9bGscUb67nU+kMtc2r58sOLoYv3Ittr12KI7VqDqbEY0+yPnNInv9CcnWEc?=
 =?us-ascii?Q?Zsp55XnmKgZzlGKuZ/xLXRcTM47rd0pBhDIm4j9Sw72/3pTKsAbi0bxh9+8D?=
 =?us-ascii?Q?4lFu8WPusGy69PbNU3n6jbKac56nwbd+mSqu62PF5ipA27t/HMZ2eAhFfHxS?=
 =?us-ascii?Q?Q4/mIpmyltw17M720gmIzYbW8rV+2NJ779f2tGVOlweikAnriINjZKcjuQpi?=
 =?us-ascii?Q?Hj9zZm4XvNnR7kERILatsXjyqzplfzs1KF29ae+TNI+KzfQxFSrvmdT5Gfdk?=
 =?us-ascii?Q?ItvKn5b39KvQeezOonV9201CqyJcA59J/MdqrtwMblT+h5gk0hd2/WpK+mLT?=
 =?us-ascii?Q?mesyxEMG9glmOV9JrxvhD2esH3MHoASGG8qUFJGpsfVAUvvb3U7H0jNRlzE6?=
 =?us-ascii?Q?u4WiQJjrHcH17/kIqg3zVcFJyDJwg2k31eDTyviLxNQucMyvXLs3E2AwqjhK?=
 =?us-ascii?Q?/PL5uyn7Y+EbcYgdnKCQy/U1uSAHKj1boUwK29V+4w+HPAMeSBgL1WiQAiAo?=
 =?us-ascii?Q?z6uXCoyOz2gCcvO+mXpyi3WazCXs2OyDceKM6YT2t+ru1/HOrlccEnLfnf1o?=
 =?us-ascii?Q?8I3xU7Xx4e3mzW/Rd6jNdxhevYjl+wrYPDycDdDyQVCfHEX44q5VXxN/QTZV?=
 =?us-ascii?Q?sdANQ50AZiGImHo34iNtCTT3WxZBYrxCd9I/E7JNj/SrnCVysQCH/q177gXn?=
 =?us-ascii?Q?owi3FrCOXTITkRdldnk3NMO15RSUtJqTdUS0dU9jPPOnwR+4xLmSWhuyaiXk?=
 =?us-ascii?Q?84+IO5JUX8MAnt8+JxE/MbXo/mmYHqPSOT4hCj94AE+YMYI4fD71P6dkJxoi?=
 =?us-ascii?Q?IAD2TuVum132Ga5trdgNzmN3gYcgmdpkASSAObFiqSznS+r+VJoeGRNmBJ1/?=
 =?us-ascii?Q?gECp9OMBWevIC+5pyOEgbpFr+7mVn8heSQZVmWmEiVQIHMiIWGx3uFP3q4md?=
 =?us-ascii?Q?NvMW9CyZWdpB3NBaLhRABcsxxczziz8+RMsvE9c0IClNxAFl880C4b42fZAe?=
 =?us-ascii?Q?pn4RLkY9zHVG7+/BawjYomNgesIVEjI0HyzUHqx8Os9J9wBTL+FB6+bpi1+y?=
 =?us-ascii?Q?FeS8XzROGgGr6yVIfpCLPjhJi70aD20tZ1biOFowHl6RqoWrebylLFEeOrLg?=
 =?us-ascii?Q?2HTd4ODvkkfQ2tZWx25RdeuJ0Qv8Dxayn+Q5B5dwep6F6QLKlH9joURZMhUo?=
 =?us-ascii?Q?zzFDOjpIwxOqlQC3INVHXX5Him9L9Fz/sB5vMhZIiAZV1lBZCGHZN2cm5cbE?=
 =?us-ascii?Q?VLuqJOf/CHWEBq/wLNwSA50sSiHEac92F9rqk+imsZf0+vwOvJP24i2iKMuT?=
 =?us-ascii?Q?Fdx8v1tjmv1phyfjPzPt6+C+VNJx55tMVRIIji+mZHkLp40/v5FtEenUGmkJ?=
 =?us-ascii?Q?2yl07RUPf0/oM3RXSs1EXbT7wVe7IcM=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eea201ac-d1dd-4905-71c9-08df54f272de
X-MS-Exchange-CrossTenant-AuthSource: PH7PR03MB7063.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 06:13:59.9359 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CPFbImvpI2FLtnmpwNUpVtAy/wqdJ9LeXqNnwvoLsl6f1lUF3KMErgrFl+Jt2WEC43ImNw+HNyL+VEbFzpEGNZHgfz28tCPmgYeI2/jm3Mg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR03MB7084
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>

Add myself as a maintainer for the Stratix 10 SoCDK board.

Signed-off-by: Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
---
 board/altera/stratix10-socdk/MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/board/altera/stratix10-socdk/MAINTAINERS b/board/altera/stratix10-socdk/MAINTAINERS
index 6733eb4f388..165fff7cdd8 100644
--- a/board/altera/stratix10-socdk/MAINTAINERS
+++ b/board/altera/stratix10-socdk/MAINTAINERS
@@ -1,6 +1,7 @@
 SOCFPGA BOARD
 M:	Chin-Liang See <chin.liang.see@intel.com>
 M:	Dinh Nguyen <dinguyen@kernel.org>
+M:	Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
 S:	Maintained
 F:	board/altera/stratix10-socdk/
 F:	include/configs/socfpga_stratix10_socdk.h
-- 
2.43.7

