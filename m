Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF24606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 13:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=UQ/J3lQ0
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 940A8861DC;
	Thu,  3 Dec 2026 13:19:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id msBlJmfoBSOa; Thu,  3 Dec 2026 13:19:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 82236862C7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796303983;
	b=sZgDNrbpSpaiRgEjTe9Si05Pjj2fh6lp+Ay2a9nVQVamivZYqLi8zNTh8S2QpwCb5XHO
	 BLWtUS5Bk2NT+ZcAZPWrYlf1lccIiyfNuJGP9UKMZMcqCvzv16ontfJcE66mAA0rX8qIR
	 3Vh6Z5221qD1276gWRzfcKKr05O4/YVQPTfkF7GBXlHFPU5I9e7oMhi2KMcqCEuVucVM+
	 ObCESTE8FjcZbZi1hhJe7Hb6/4LhnA30/Ukgppg/+reFMLGrmIOvRrhSzR06nBiHaeyas
	 GbCaR8lE9+nCfbdOKHVjh8mbnW5kl2iaUxJfG/aI2B8ONGQc4cSYjOOhTteqlWqToWA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796303983;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:Received:Received:
	 From:Subject:Date:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=CDuwneUdklTb/v7BOI+sbPXdwt8DKR+/wfXyvWUvm5M=;
	b=RYtT8Zxavm/JSZtZJZcsFB4D/RmRl9pFucAJSkmQa6Yb5pxp5dV0LB2RL+ofVigQZNu6
	 R+fIM4rBpjeflFpEvt6ej4cuDFw0kMkymEiEP5+F2e8CMJYQ8UgKjwJfpQp9SNrvm9rNk
	 fmvvLocsfhi7+APTWUnj85Gu3XMQious/shlYvAdPFS5j0WQBDkUl4EhDTmcz+ijl1w0o
	 s/8MGAXyHGo8pR5ahdt32V3P+VZj3h69svBnqrAkql7wA4IJglJJlawgkPqK4s2Y/ijpO
	 z+x7HMLW01ZwsnKxc1fnpfW/EWb2j6AT/YE9pIeAxuuCO7LAmaUg+EgxIw7OeGx0tvQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=none header.from=data-modul.com;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796303983;
	bh=CDuwneUdklTb/v7BOI+sbPXdwt8DKR+/wfXyvWUvm5M=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=UQ/J3lQ0uFwKQ8P3sBrQSi77yiGmN9tDfmByEGg0Nha6XkWHmyqHP7ddTTdx9mHPq
	 U54pyMES40PR/5fx4ywvd33TSTiJ/lxA0iteF7VYUHXKc/WXKiDHUErrtl2jDbgPmu
	 aDZ9b/VgQcHhKG+AmlarBFdOpKozFLkyfayDjRLVqxP9hunl65PWrMLXD8F1Wy/Hyk
	 Ud2Q70iNDTx2NpSWkD/nIT9IC68Do9wIkALxUfB20UytEoBGLbyTMOhyBMqf1LEY2D
	 X6OXAc45Tkk87lpubyHc3GuMRIXC0NtgnlfKIBc2AK2eHu3+vqQ66rN3V5+N5D8KNf
	 uRVLkfHH8+tXA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 82236862C7;
	Thu,  3 Dec 2026 13:19:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2182E33E
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 08:56:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 13A0C860FA
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 08:56:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sJPHw1pPZolp for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 08:56:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 59A78860F7
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=194.104.109.119
X-Greylist: delayed 72 seconds by postgrey-1.37 at util1.osuosl.org;
 Thu, 03 Dec 2026 08:56:35 UTC
Authentication-Results: smtp1.osuosl.org; dmarc=none (p=none dis=none)
 header.from=data-modul.com
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=194.104.109.119;
 helo=de-smtp-delivery-119.mimecast.com;
 envelope-from=bstruempfel@data-modul.com; receiver=<UNKNOWN> 
Received: from de-smtp-delivery-119.mimecast.com
 (de-smtp-delivery-119.mimecast.com [194.104.109.119])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 59A78860F7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 08:56:34 +0000 (UTC)
X-MC-Rep: binary re single
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazon11021077.outbound.protection.outlook.com
 [52.101.70.77]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 de-mta-9-9mZB-bPZOlGbc-wwDNnW6Q-1; Thu, 3 Dec 2026 08:55:19 +0000
X-MC-Unique: 9mZB-bPZOlGbc-wwDNnW6Q-1
X-Mimecast-MFC-AGG-ID: 9mZB-bPZOlGbc-wwDNnW6Q_1796288118
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24) by GVXPR01MB11721.eurprd01.prod.exchangelabs.com
 (2603:10a6:150:2c2::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 08:55:15 +0000
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 ([fe80::561d:c9c2:9299:e2fe]) by
 AMBPR01MB12905.eurprd01.prod.exchangelabs.com ([fe80::561d:c9c2:9299:e2fe%5])
 with mapi id 15.21.0688.009; Thu, 3 Dec 2026 08:55:15 +0000
From: Boerge Struempfel <bstruempfel@data-modul.com>
Subject: [PATCH 0/3] usb: ci_udc: fix a crash on a mass storage reset
Date: Thu, 03 Dec 2026 09:54:26 +0100
Message-Id: <20261203-bst-main-ci-udc-dequeue-flush-v1-0-7b3279b0a4f8@data-modul.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMSwrCQAwA0KuErBuYTqHiXEVczCe1ER110hSh9
 O6iLt/mbajchBUDbNh4FZVHxQB9B5jnWC9MUjAAeufH3jtPSRe6R6mUhaxkKvwyNqbpZjrTwaU
 xHiPHYcjYAT4bT/L+/afz32rpynn5prjvH5LuwGqBAAAA
X-Change-ID: 20261202-bst-main-ci-udc-dequeue-flush-70b6a9aea33c
To: Peng Fan <peng.fan@nxp.com>, u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>, 
 Ye Li <ye.li@nxp.com>, Boerge Struempfel <bstruempfel@data-modul.com>, 
 Boerge Struempfel <boerge.struempfel@gmail.com>, 
 Xu Yang <xu.yang_2@nxp.com>, Jason He <jason.he_1@nxp.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: ZR2P278CA0042.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:47::13) To AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMBPR01MB12905:EE_|GVXPR01MB11721:EE_
X-MS-Office365-Filtering-Correlation-Id: 5f2e2dc8-7362-484d-486e-08df511b25c9
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|376014|366016|7416014|23010399003|1800799024|55112099003|261028144727099003|10067099003|56012099006|261026140227099003|261021123027099003|261022075727099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|18002099003
X-Microsoft-Antispam-Message-Info: uM/yrsrWpafq90Y0c5oAasmIKCtGFjNfEB89cEuatwkTFhF4olcBq1wEPlzARImcYIQC1zLIn6EPxwSMG/aL7GUYEKCMQxFFJobczGwTW67DZ3xrZ7qmLJhQim9gbutYJGU6XMyZ7EJSlFKXc/Q+gLROQ2FBs9ahnyCvA1AGXBONkgTas0O4OhdRx59tH1ZPPimDIH+ZNAIR/nQEg7hxzpnVZYutZUkniR1au6C4AYibNDZaNZroPU80suPKT06Be452woT1lLZQ+c4VkWCMmu8oMCeyVL630uaVUxQ1K50VjgVT+W10h5yBIGvTb95v0VtQBcrCrNXzPimbsfV5HR2ZIHDsEkubZzZr9KV2NBPw1Vbh7+40zAu+qrjrPF4TOZTPHIsBljfBh2u+EJx+UUa2AK89+HrHECyrWIdvLcMN3VfKRqy47dIP1LuXXX2gjVmFh5WKApX7/oWkFMNpmRazpF3crQivV7t/ybYNVsLnQ9NZvPRvrIfqdPi85Zy+LUKLKrhrDHVS/I8HJRMCyDF36sN0JMSiT1izheZQnOhNxUEODzmNpOY66hRqykPH/RflGmVlc1IzpiGu3dMPfDw19xYhenHH2Qm5WONzVy/+CoEGaPOqNJjdu8lriDbyi06SGOoP930F8GToljw/v43sTj9/SOSEGOvNaKqWy/4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AMBPR01MB12905.eurprd01.prod.exchangelabs.com; PTR:;
 CAT:NONE;
 SFS:(13230040)(10070799003)(376014)(366016)(7416014)(23010399003)(1800799024)(55112099003)(261028144727099003)(10067099003)(56012099006)(261026140227099003)(261021123027099003)(261022075727099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(18002099003);
 DIR:OUT; SFP:1102
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SWZBMSt5OG5HWTBPMHdoaC9jWTlCVGJVTnpFUjdnQllla3JldU42TGRTS2NI?=
 =?utf-8?B?ZjczNWk0bEdlOHJEUFdNaEV3RFJPK2Q2RlNQVjI0NCtNUHNFWXVsYk1ZK29m?=
 =?utf-8?B?V0Y5eUdTQk9OTHd1VzJvcXFZMFFIOWw3R3FaamlxSHNWcTNKdldERFkvUVIy?=
 =?utf-8?B?ZzBFSGJMb3ZocnhTQTZmMmJvcWpUaHJjQ3B2ZTNDZnhEblVhTEozM0dDQTlS?=
 =?utf-8?B?dHRuNXdvWmN1cjNWa0duaWlpeWtkMnZIbWhNM2VkbTYvREU4NGFPL0REa1hR?=
 =?utf-8?B?TkY3K0NrT3U4UUxORi90cCt4Vy80QnJmVVRQQksxQmp5aUVFQU9HZU1LTkNj?=
 =?utf-8?B?TStvUzlsK05RZFpHTEdvODRHUklaSUJkMDB5K2tZUXREY3dYRW5CbkpSY29H?=
 =?utf-8?B?SDhWamhXYVY3OC92K2FDeU5sSkY4cThxdXBaTy8vbDRpam1DLzhrWUZGdUdK?=
 =?utf-8?B?aWtxbWRpdWJ5SnJ3SXBUYThNUWZOMmdpMXdMOHNNakM2cjM4RzhwazRjMEV0?=
 =?utf-8?B?dzRTdlhFVFIvWDNRWTN3SzhtaGRlczdlSEZOQ1g1VnZxdGRTMnNDM2FuZnM2?=
 =?utf-8?B?NUhETUZYa3JXNFBHWFpmcC8zeENpNlhqbmdwOGxjNExtUjNPR0VQWmtWckEz?=
 =?utf-8?B?NE5ZYmxhdFRVM3NUeU4zZ1A4TWVaNDlNNDhFaTVGKy9rZ2xDZXAwR2xMdSti?=
 =?utf-8?B?a1cwWm9QVnFDTGNheWI5OE1NR25neFR5TEw2RVB3TUJLTmpONEVFMUw2SjVy?=
 =?utf-8?B?U3QxNDNrSWR3L0RCaWFjbzI4T3pkTjNFVTNRWDFQWm8zelZSUlhWV1oxMWdQ?=
 =?utf-8?B?NkwxQ01rTlk1bFZNelhaRjlEQkR1KzcyN2Z6Nmw5N0o3b0tBRDNoQlg3aDFk?=
 =?utf-8?B?WnJqRGg4dlB1M0puaGdEdmFzTkloR2tNanF6Sy9naEl5Y3ZyeFdYeXU3QUN1?=
 =?utf-8?B?YXgrcWxQMmNianNkTnRmbWdXcVlteTBaTFhaWUIrSTdrekdGY0l6alo1b3F1?=
 =?utf-8?B?alEwaUNaa0E2bUo2cTIvdUhnWThoQTVvcHRCcE0rTklsMVV5WWV6d0p4S28z?=
 =?utf-8?B?T2lITmRaT1RmUGNIaGNnNjVaYWRVTjVSSXE5UlJpNm5kRHpDTGl6K05OZElW?=
 =?utf-8?B?M1M0QnVDTjQzd0cvVjc4NEhrUjZNYmNaOVhVd24xNkRSYXVvb21VeWpRVTM5?=
 =?utf-8?B?SGplcmtpNTR5RTNmNzVIV0FlT0ZheVhTdkhabmpBSUF1KzhubUQvREczc1B1?=
 =?utf-8?B?QkkvQXA5TG9pZHlHOW11V3Z1aGhueUE0Z08wSUN0TGduRXVCVWZGQ0oxVHVM?=
 =?utf-8?B?STJJS3kwZ0ZYVnlHWngvVm10emZkaHhHamFWbm1DNnc0Wld5dFlUaHpYRFZV?=
 =?utf-8?B?a2MvaGdEZzJUNThhT1Ezc0wyK05zU1V6RzhtNEtOSW16cHdlYlVCVU9ZMnpJ?=
 =?utf-8?B?bTZoUy8xVWovOGw2Zk1BK0F6ZUFFdFQweC9teC83WE9wRGh6VUZyOFAvSHpU?=
 =?utf-8?B?SUlPSkJjMzFuTlZrazlKUHdNMHh5UjZzS0FmSHoyM01uTzI2QXFvNXlHS1BQ?=
 =?utf-8?B?RDJ5VXE5YlI4SERTZHh4T0NjZFRlNkZsOFR4S0NBV1VtaEkrRXcrMGNaelZD?=
 =?utf-8?B?NzYwUmJVTW1tSFpVWFhWK1VjUmE1c1RrckRJSVA2VTI3UTVJcWM2WktrTjlU?=
 =?utf-8?B?Z2IxT1dtdkVLM09YczE1RlhoSzRJWTEyaWg4ZWgwVHhuSGpFSlFYc3pPamxY?=
 =?utf-8?B?NWhZYkxwMVorQWFzREtoK2NBTVB1Z0wxSkY3MU9RZ0xMM2RscVdZSGFiU3RN?=
 =?utf-8?B?UkxKdGJFZURyQmZzU284Smt3VHRQVVg1cSs3a0FOTTFFQkVTNGpDMm1ENi9B?=
 =?utf-8?B?TVJ6ZVdFdFg4aGN6QUJSUDZLY0ZFRkJEb0lCdWlHYzB3aHFwK1VvNjFsa0lS?=
 =?utf-8?B?bk82dHY3WWNacld0Vzk4eSt3MUsreTk4Q3J6dlkwWko1MEpjTnMvMHJwQStJ?=
 =?utf-8?B?QXdzY3JHcm9PdmYwV3ppQWdMdWR4VWFUYVdkc3dCbFhPR3pISXVvRjFVSFh3?=
 =?utf-8?B?b000dFZJTk9YNWVNMDNOckowSTR4VS9IMFRzZExxMjJCK2dnNEx3SW9vUHEv?=
 =?utf-8?B?aFZXTjQ2S0p4UHlJdkhuYWw5cThsRittdG9VeFJ6YU82ck1naTMxdDVnNTFu?=
 =?utf-8?B?U0d3RjFKdStVUmNzanBweWwvMzJBQ21HeEJYZEU5R3BCdEJ4WHZyUlJuS3RJ?=
 =?utf-8?B?LysvUnh1YUxVNG9YRGtqcVhvd0dtYm1xOE14QVAvem8weEVsQi9QNkJNOFZh?=
 =?utf-8?B?TEVGUDFVb0gwR041QjViVTgydjY1QjdEYkJjS3ZCV1dsc1FWT1lVQUNqNjll?=
 =?utf-8?Q?lODVBaSKotLzmjP+1zawmGJ2kHzBHxv0wdRF55qxzkH2F?=
X-MS-Exchange-AntiSpam-MessageData-1: qJjcqGtbuvs4IJ/yovnOIvQW72Tj0fiFD6c=
X-Exchange-RoutingPolicyChecked: OB5X7HIRnH3M42c92R//4sauecScDbv3PhGyW9tjT+LGESeQMJWMLaJh/yxZDqxMTzDMKzU+e1KvvBdvZ6fI8WNbB/aewj4kepgoWaAqsnNT11WsiJVTH4i8e+qDkmsKOKTlmgypjfrgyoQKUC8tShvBj2atd4tWYmFgGSJ+PhOAZXf3DAWl5F7dwmDb41kELIkJKZIYxn8599bXg14lhAme9tHD+ckjejTpAUMnLzQKo+73zh1icq6KHco/AuTS3aaUN+46YcNlEy0R2LC8i5zb8iLc8tmb4WSAnP74x8YbXFiFKa37tRgI/bjV1+szrSNqsWAidF+xCsmdkBXowg==
X-OriginatorOrg: data-modul.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f2e2dc8-7362-484d-486e-08df511b25c9
X-MS-Exchange-CrossTenant-AuthSource: AMBPR01MB12905.eurprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 08:55:15.0666 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d72fb47f-f4be-4915-91c7-ebd53299157b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Fn/7dJ1t+tjBQJ0LCFJNoPakCpzyfff7ihTzLoZjhwIrEpK0GwImx08hlsb2Scpg9Ekw7AX/tytG1dMn3wWNx9lrr0ubXeSwMk4zIhEUnds=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR01MB11721
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: RowbIxenUvTF9jwvGNsN1YrRqKjvl0Jqs4Sec-HFrxQ_1796288118
X-Mimecast-Originator: data-modul.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Thu, 03 Dec 2026 13:19:41 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A Bulk-Only Mass Storage Reset during a ums transfer crashes U-Boot on
ChipIdea controllers: f_mass_storage dequeues a request the controller
still works on, and its late completion hits an empty queue. Patch 1
stops the crash, patches 2 and 3 take a dequeued request away from the
controller.

Tested on an i.MX8MM board (imx8mm_data_modul_edm_sbc_defconfig) with
ums and a Linux host, resetting the device during a read:

  dd if=3D/dev/sdX of=3D/dev/null bs=3D1M count=3D200 iflag=3Ddirect &
  sleep 3; sg_reset -d -N /dev/sdX

Before: Synchronous Abort. After: ums keeps running. Getting the device
back on the host after the reset needs further changes in f_mass_storage
and ci_udc, which I will send as a separate series.

---
Boerge Struempfel (3):
      usb: ci_udc: ignore a completion on an empty queue
      usb: ci_udc: factor the endpoint flush out of ep_disable()
      usb: ci_udc: take a dequeued request away from the controller

 drivers/usb/gadget/ci_udc.c | 63 +++++++++++++++++++++++++++++++++++++----=
----
 1 file changed, 52 insertions(+), 11 deletions(-)
---
base-commit: d1caced3a435607435cb7969e34499051a4ac1e6
change-id: 20261202-bst-main-ci-udc-dequeue-flush-70b6a9aea33c

Best regards,
-- =20
Boerge Struempfel <bstruempfel@data-modul.com>


