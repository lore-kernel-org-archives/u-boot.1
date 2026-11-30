Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2DD0606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 11:51:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pykYWEtY;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CxuHpaWT
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8CF81606D6;
	Mon, 30 Nov 2026 11:51:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y3RvxAZG0KeQ; Mon, 30 Nov 2026 11:51:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 43953606DB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796039463;
	b=EdiU0FzG9W+rwmxHcs2b81sG5ese7qgWeE+IKMmAbRcHJWoB8UYqxEdhpbOq02+d5nHJ
	 Ov8RlBADxi6LCHcDFrudy7G5vIoXuWS3lhonOKxWSRxLx1IZwXhGdGwmTtR/8ckZfykR4
	 bqN+ZWeyEmQBalzsEQ+zoeSoRaJNQq1blDF3MhzRR3LvHp4ARuMlES6OItUOSkMnagvvT
	 pIuz+6YO1srs8qO0dAACZeeb91iDvN9LsUu6jZOV6iY+vKcFto2zpBWY77B14ZgTlEX8G
	 O4ugfxyKAmm2pcBgctYF3wYgwqkOC1hfH3a98hES0RV4vYSP44PsHHOkHf9Dtln26Kw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796039463;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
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
	bh=4sMKw5/UfMDo4OARIgmxQ84av9y3ofPZYzVAp8G5QAs=;
	b=j5hDDFXgr59MGCaO/WX85+oJBk1Twc4Lgbiv2aY6fmOMKeH/WZsr387ZdzJj/FUpsR+5
	 eOTxgA+BIITk510FwoWFeiXhAixOlKT2SBJiMYL3bW7CIIwKSYSoBSVRmhCRYrA8BMDuj
	 iHuYeHR7gXFWWnyHxosqq43TvX9bnm2bIFUwYuXsppz25RB/FrlCHPRLFB3CTFLihmILq
	 DLfRYPllC9g9WrEz6fHn4bNSixjeQCuWgYDJC6Qhk7FSCzjZZU6XG/oOVNHWlAhVlQyvC
	 rSkknB/y7mnXqT4lT1rcN8yGH6zYPiQBF1Ur5a4GMnrHIP2efFWGvbGl945y65GW0qg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796039463;
	bh=4sMKw5/UfMDo4OARIgmxQ84av9y3ofPZYzVAp8G5QAs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pykYWEtYdH6rbiM5CKBZWa/y8sBRWxYxd2TgYdWgWj1tKI3ojwTchsjTmzkB/SUkF
	 lpnqPUOWs+5JLaMEcYDn0zfPz5UxpepSMuSfR+5UYM3vXxipAOX/LAp5Y5hHAPb+xY
	 UDGYA2BjccOVbTyJF6auP62JfbIXdDGixmiwGEnC5WWZBmJhofADxG5E3Y33eYZ5Yb
	 lMGlVGoEFdN2Ur0ZxjUOoyYbsIyIjo6duNLs+AAapDFtd5Mi/E1dkoVFFY1k+Zm1lS
	 xP/g2MgutiY3pthZyJ3BLbgy1pHaqw8Nf0ZHIVQZe9EQZlDjcTBxjaJb8BhhUFr4v+
	 G7gHhVtgt4tkg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 43953606DB;
	Mon, 30 Nov 2026 11:51:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1EE49712
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 11:51:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1C16580DCA
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 11:51:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4QdHaCIjAYeT for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 11:50:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3ACFD80D85
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c111::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c111::5;
 helo=dm1pr04cu001.outbound.protection.outlook.com;
 envelope-from=michal.simek@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=CxuHpaWT
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazlp170100005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c111::5])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3ACFD80D85
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 11:50:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4sMKw5/UfMDo4OARIgmxQ84av9y3ofPZYzVAp8G5QAs=;
 b=CxuHpaWTXMut6fK0DompZVJuc+Db9QiYbKBUyolmCWwitGnC1/ZE2aw1HeHEh3xMvmBblFj7aH9+/WocvbwmkC08VeyO3pxngOUbc027EhR4/wMFV6pdzosFkDCnA5jhK6kqOnOsGdE++92WjfMMpvjh8532LYPuK+C2PuuKWFs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS5PR12MB052986.namprd12.prod.outlook.com (2603:10b6:8:47e::11)
 by PH7PR12MB6906.namprd12.prod.outlook.com (2603:10b6:510:1b8::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 11:50:54 +0000
Received: from DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48]) by DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48%3]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 11:50:54 +0000
Message-ID: <d5622a2c-959b-444d-bc05-6c8713716bdf@amd.com>
Date: Mon, 30 Nov 2026 12:50:46 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] arm: zynq: Add missing handoff script to XSA flow
To: Sune Brian <briansune@gmail.com>
Cc: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
References: <20261112061704.357241-1-briansune@gmail.com>
 <1c755e18-e79b-45f5-9eab-3f0a2d77aba8@amd.com>
 <CAN7C2SD1-32KmrHouwF-aSspvgomCnynB4hnuUHsVZx_VT+_Pw@mail.gmail.com>
Content-Language: en-US
From: Michal Simek <michal.simek@amd.com>
Autocrypt: addr=michal.simek@amd.com; keydata=
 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
 mpwx1d8=
In-Reply-To: <CAN7C2SD1-32KmrHouwF-aSspvgomCnynB4hnuUHsVZx_VT+_Pw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VI1PR04CA0123.eurprd04.prod.outlook.com
 (2603:10a6:803:f0::21) To DS5PR12MB052986.namprd12.prod.outlook.com
 (2603:10b6:8:47e::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS5PR12MB052986:EE_|PH7PR12MB6906:EE_
X-MS-Office365-Filtering-Correlation-Id: 16567402-335f-4fbc-3f35-08df4ed8303e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|4143699003|11063799006|6133799003|32116099003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022113327099003|261022105027099003|261022075727099003|261102123227099003|261021121427099003|261021135927099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: DB9a6iYs4UBa2Vpe/oVIfCmQWtiBhWg91HYalsgQxWfmlySK0mTt3rbzGiSkQs3FZ/r556LVjjMiAivcy0jCiq0o6jYF2Bq9K7IDwSG9EmAuKhcMoGkwxXXrcfArSNmBIhdcLXq1k470jQi3BJdwR640LwkMrB3Ary0+/Ju9FUQNYn+7Gv5ly2O0mKuNyDIOW3eAJmIQLU7MohuxLA6FBVBcLi/qrEuk460LktV5GipnooKKFrA/gi/Dhog+fQ5uHPasbvWgrQCswv64cETVJ9nBMoEcCrCZOuhBYhT/xu5HQM1qq9rVrJlzZjPnlrdOmisSm65HaQUySdZK3wQ64o0R8qyt1Om1M4jbN+IIvXxNn/92pyqfs9K3bAxDv4qlkomrlbUDZtDR65rbrmagOAxOHNHPxouuvv/Ejya0kpi+o0pMVeTS9BxNk5aldhStpir7zrpmo7e8LMAFGKIpydgtRPJ0v3tPJDbxmaaAN5+EvvVsKM8WC7BOwtW7fH6porJBFmhoy4csTaOp0gyao4nGs8EFSfvVEvCczbmMm/kyJD1RGNmu5n0B2SMj0Xgr6B8YCi8qSKG8jEta+PxvFD9kHomkmJV7SKKK0JIU37B0p09KMsZzuvYQ90lozoLt
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS5PR12MB052986.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(6133799003)(32116099003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022113327099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021121427099003)(261021135927099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TTJIR0ZKR3FZSk9HTWJOaWQxM3JKZmUzWXE0VndTcEJ5R0M5SzhZTW95SCtL?=
 =?utf-8?B?TEVHMDNEM3I4d2FyRlNGRVl4YlRLa0pjZDRWT0dWaXVFSGhyZHhuT3hJYXpm?=
 =?utf-8?B?RXJuTGVSUEYyendiek1GNjhCa054SFBiV3FrZDQvZkw2YnRsMFFsM0FXcnBN?=
 =?utf-8?B?N0Nobmx6NHVpdjRuQkRRc1FXSFpCM3NhSzBFdENVV2wwN01mbDZjL0pwTnhD?=
 =?utf-8?B?ZTdNM3B2QjFKdm9Ec3pZR21teFhxUjgyNElLTGZTSG1VbDl3Rzh6cWhqNWFu?=
 =?utf-8?B?YXRNZVgrMnlYRUVybDhtRDNhU0dIZnBXQm05TFB6MW1IakJKLzJvNlZHVXBV?=
 =?utf-8?B?TVB3SGVaR2ZGOVc1SzUzb2d2UklHMS8yM01TNU9IU0RraEJVRm5RODJYbDJq?=
 =?utf-8?B?Z1dJNFpDSk1HblRBWUVkWlpxVXVLb1haSzhPWVRyT05YcC9qVTV2bFpHWWVT?=
 =?utf-8?B?WFFhN3YxWU56Q1BnQzhwK0oxZWhVcDZ5M0dEVktKTVlUM2lrbVc1THYxS1NX?=
 =?utf-8?B?QmhTRmFmZ1Q1Uk8vMlpxSU1rOCtpbmxKYlNRaTdhRGRaemZLemRrYjJRdjRa?=
 =?utf-8?B?dW1qNC9MWHg2RUtKMTM0R1BSZklkc2tQQ3QwVVd6THlkMVVJTFBMVDVqSFZw?=
 =?utf-8?B?YUtSSnNBNzFaa0xqWkIzNytkTS9kQnhmZlVjTzFJZklyQjN4MjBmVHV4ZEVC?=
 =?utf-8?B?dkVVZFRDUnlTc2NaQUVEbDEzaWZxMS9uTVFqdU90M0prc3pBTWRqR0hrYkRj?=
 =?utf-8?B?dFc2eEY4aC85OWJnRzBmcnEyUmQ0bHdhYURld2JGL05ydmhEeTZOT2xxQ29z?=
 =?utf-8?B?anFmMFByUW5wemFWRWFyWTFYdWsxM09JeUNjSGdZV1F2Z29la1FMa0JvNjJ5?=
 =?utf-8?B?Z05EYkpucHNYZXNSQUhjZVEwc0MxM1FrNmlZS2ZoWWYxS2phUkFZNEhoUDZU?=
 =?utf-8?B?TjZpM3QwQlQxWkpuWVFsMDhXYW9tRzNsSnFNNkkyN1Zwa2xNcFJhUVIwT29n?=
 =?utf-8?B?V2Y4S2NHRmM1aTNOeldzRTJLeEVBZERXOTdvdlZNdXk1TG5PVGlPNzJKL3Q1?=
 =?utf-8?B?ODBzbWphajJTYkZzUGl2RDVndG9ZS21BRlZ3V09HOHkwVGNZRGJaVTQ2R2Fy?=
 =?utf-8?B?U3ptZDR1S0NpdWZNdU1ReExicnhTN2Y1SGxvT3NOb2xmSDVOK1RkUEdFRXdS?=
 =?utf-8?B?MkkvSmQ3SUpqNG9FazlsS3VPY1FwSlRJNklrTHRZNDMvMXJuRkNaK1BteERt?=
 =?utf-8?B?dzhya0hRZVF3TWZDU09NTGgxckE0aVVEeWFmSGhpVXNWb3F2YVpORFp0UXdq?=
 =?utf-8?B?d2FEUnlUNi83VlV5RFoxeTc4clk5aWwwOHdTdFZLMDJtbEoxQ0lReDNqNjJP?=
 =?utf-8?B?NmVoMWpma1hST1ZWbHRqQWxWSy90TGpaNk1hNW5KSEFMVzhqUHliSWpVamtG?=
 =?utf-8?B?eUZiSzl3bkU2RnlmSjVWazdjZmYrdk5oQzN1STRxY3hwMFU1cEJ1MHNlb1JM?=
 =?utf-8?B?eC8vUHZSOWx1cFhhWEszWDcveWFFbDRSbGtwdmh1N0tyTkdhQ3JsekhieE53?=
 =?utf-8?B?Qnhhb3pRSkdldnBVVXpMSnVaQVRzVXk2Z1BBalNnV2RDY3k1K0NXcDltQ1oz?=
 =?utf-8?B?M21YRnR1anEwOXYvbjNVUkNZK0dud0Nxa0xiaTk1ZHZKN3lHd2Jwd2g2V3R0?=
 =?utf-8?B?UE56NWJ4bXFaWjRmemowalB1dXg1U1RDd3NkbVZCWVlrVG11YWFObW9OS3Fx?=
 =?utf-8?B?MTltOTZxMVVsZ2tlOG14QWtxYTF5eWRJd041RHE2b05MQzdqMC9jT2hVT2li?=
 =?utf-8?B?ZlFZQm9FMHI3SWFIbnAxZjR5c0FGbGx2SzI5Sk54MFRnSmowRDBDQUlCYTZ1?=
 =?utf-8?B?NGhFZWFyRlArWTNaZjd0dU1JQTV6QktnYjdPeUlBbHpZdDRlRlNMWlFIckl2?=
 =?utf-8?B?a0pkZ05GZzlwTlNyRTlFQW5ienBhTG9JY3lKTEpDVmF4aXplT2VzemR2dVha?=
 =?utf-8?B?Q3o0OHQ5WFhUU0Zmd3c3SFA1Z3RLYXIwL1dsNWxlcFcwSjFGWVlCNkJUUkRZ?=
 =?utf-8?B?VlBneGxvZzRlN2pxQnNJUlMybWl3aDBCOUt5ejNWRDZMYy9NTFlBN0F4eXdu?=
 =?utf-8?B?Yzg3b2gwTHorK0VnUVZaNENCNnV0M1hLSzJuU1RZYy9MNnd6ZGVhcnd6NHNU?=
 =?utf-8?B?R3I1b0NWb0pyVy9ua2IvTDlwM0pCOXZQYjJydUNqU2NVRTZ0YkxhUlUwbjZx?=
 =?utf-8?B?dks1QnYzVzhVeXByc0ljdjdsSDg1bTI3djhvb1BWZituLzJKL1Z3WjVuRFRV?=
 =?utf-8?B?RUpKN3dBaitFajZTTU5nRnZwQXkyUVpvL3FLMGt2ZFA4RHZhbHVlUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 16567402-335f-4fbc-3f35-08df4ed8303e
X-MS-Exchange-CrossTenant-AuthSource: DS5PR12MB052986.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 11:50:54.0272 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: d1zlL9y2yvUrhZjftLSlHPs/PJT0MgBAem2vwfsm7QzU+u+SaoX4ZgrOv7prcoqu
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6906
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-22.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/30/26 12:11, Sune Brian wrote:
> On Mon, Nov 30, 2026 at 4:03 PM Michal Simek <michal.simek@amd.com> wrote:
>>
>>
>>
>> On 11/12/26 07:17, Brian Sune wrote:
>>> Adds XSA handoff for ZYNQ core modifications.
>>>
>>> User now can place XSA file next to the board folder where auto
>>> generated from Vivado build flow.
>>>
>>> Signed-off-by: Brian Sune <briansune@gmail.com>
>>>
>>> Changes for v2:
>>> - Add HANDOFF_EXEC gate script run or not
>>> ---
>>>    arch/arm/mach-zynq/config.mk | 108 +++++++++++++++++++++++++++++++++++
>>>    1 file changed, 108 insertions(+)
>>>    create mode 100644 arch/arm/mach-zynq/config.mk
>>>
>>> diff --git a/arch/arm/mach-zynq/config.mk b/arch/arm/mach-zynq/config.mk
>>> new file mode 100644
>>> index 00000000000..126369b3792
>>> --- /dev/null
>>> +++ b/arch/arm/mach-zynq/config.mk
>>> @@ -0,0 +1,108 @@
>>> +# SPDX-License-Identifier: GPL-2.0+
>>> +#
>>> +# Brian Sune <briansune@gmail.com>
>>> +#
>>> +# HANDOFF_EXEC
>>> +# ------------
>>> +# Unset      - skip handoff XSA preparation.
>>> +# Set        - HANDOFF_EXEC= , skip handoff update operation.
>>> +#      HANDOFF_EXEC=0, skip handoff update operation.
>>> +#      HANDOFF_EXEC=1, do handoff update operation.
>>> +#
>>> +# HANDOFF_PATH
>>> +# ------------
>>> +# Unset - Board path where ###.xsa locates and "ps7_init_gpl.c" should be placed.
>>> +# Set   - Custom path points to "###.xsa" file.
>>> +#
>>> +# HANDOFF_KEEP
>>> +# ------------
>>> +# Unset      - Clean ps7_init_gpl files.
>>> +# Set        - HANDOFF_KEEP= , Clean ps7_init_gpl files.
>>> +#      HANDOFF_KEEP=0, Clean ps7_init_gpl files.
>>> +#      HANDOFF_KEEP=1, Backup header files and rename to "ps7_init_gpl.c.handoff_backup.<timestamp>".
>>> +#
>>> +# Version Log
>>> +# -----------
>>> +# Date - 2026/11
>>> +# 1.0.0 - Initial Release XSA handoff for custom boards and existing boards
>>> +# 1.0.1 - Add HANDOFF_EXEC to gate: immediately escape on HANDOFF_EXEC =/= 1
>>> +#
>>> +
>>> +ifeq ($(CONFIG_ARCH_ZYNQ),y)
>>> +ifeq ($(HANDOFF_EXEC),1)
>>> +archprepare: zynq_handoff_prepare
>>> +endif
>>> +endif
>>> +
>>> +define COMMENT_C_FUNC
>>> +     FILE_PATH="$(2)"; \
>>> +     TEXT_MATCH=$$(printf '%s' "$(1)" | sed 's/(/\\(/g'); \
>>> +     C_FUNC_HEAD=$$(awk "/$$TEXT_MATCH/ {{print NR; exit}}" "$$FILE_PATH"); \
>>> +     if [ -n "$$C_FUNC_HEAD" ]; then \
>>> +             C_FUNC_HEAD=$$((C_FUNC_HEAD - 1)); \
>>> +             C_FUNC_TAIL=$$(awk -v start="$$C_FUNC_HEAD" '/^\}/ {if (NR > start) {print NR; exit}}' "$$FILE_PATH"); \
>>> +     fi; \
>>> +     if [ -n "$$C_FUNC_HEAD" ] && [ -n "$$C_FUNC_TAIL" ]; then \
>>> +             sed -i "$$C_FUNC_HEAD,$$C_FUNC_TAIL s/^/\/\//" "$$FILE_PATH"; \
>>> +             echo "[INFO] Commented out lines $$C_FUNC_HEAD and $$C_FUNC_TAIL."; \
>>> +     fi
>>> +endef
>>> +
>>> +zynq_handoff_prepare:
>>> +     @set -- $$(awk -F'"' ' \
>>> +             /^CONFIG_SYS_VENDOR=/ {v=$$2} \
>>> +             /^CONFIG_DEFAULT_DEVICE_TREE=/ {b=$$2} \
>>> +             END {print v, b}' .config); \
>>> +             VENDOR=$$1; \
>>> +             BOARD=$$2; \
>>> +             if [ -z "$$VENDOR" ] || [ -z "$$BOARD" ]; then \
>>> +                     exit 0; \
>>> +             fi; \
>>> +             BOARD_DIR=$(srctree)/board/$$VENDOR/zynq/$$BOARD; \
>>> +             if [ "$$HANDOFF_PATH" ]; then \
>>> +                     echo "[INFO] Using manually specified handoff folder: $$HANDOFF_PATH"; \
>>> +             else \
>>> +                     HANDOFF_PATH=$$BOARD_DIR; \
>>> +                     if [ ! -d "$$HANDOFF_PATH" ]; then \
>>> +                             exit 0; \
>>> +                     fi; \
>>> +                     echo "[INFO] Try auto-detected handoff XSA: $$HANDOFF_PATH"; \
>>> +             fi; \
>>> +             TEMP_DIR=$$(mktemp -dp "$$BOARD_DIR/"); \
>>> +             trap 'rm -rf "$$TEMP_DIR"' EXIT; \
>>> +             XSA_FILE=$$(ls $(srctree)/"$$HANDOFF_PATH"/*.xsa 2>/dev/null | head -n 1); \
>>> +             if [ -z "$$XSA_FILE" ]; then \
>>> +                     exit 0; \
>>> +             fi; \
>>> +             echo "[INFO] XSA: $${XSA_FILE##*/}"; \
>>> +             unzip -q -o "$$XSA_FILE" ps7_init_gpl.c -d "$$TEMP_DIR/"; \
>>> +             if [ ! -f "$$TEMP_DIR/ps7_init_gpl.c" ]; then \
>>> +                     echo "[WARM] XSA unzip unsuccessful."; \
>>> +                     exit 0; \
>>> +             fi; \
>>> +             if [ "$${HANDOFF_KEEP:-0}" != "0" ]; then \
>>> +                     echo "[INFO] Preserving old GPL files..."; \
>>> +                     TIMESTAMP=$$(date +%Y%m%d_%H%M%S); \
>>> +                     for f in "$$BOARD_DIR"/*.c; do \
>>> +                             [ -e "$$f" ] || continue; \
>>> +                             echo "[INFO] $$f -> $${f%.c}.c.handoff_backup.$$TIMESTAMP"; \
>>> +                             mv "$$f" "$${f%.c}.c.handoff_backup.$$TIMESTAMP"; \
>>> +                     done; \
>>> +             else \
>>> +                     echo "[INFO] Clean old GPL files..."; \
>>> +                     if ls "$$BOARD_DIR"/*.c >/dev/null 2>&1; then \
>>> +                             rm "$$BOARD_DIR"/*.c; \
>>> +                             echo "[INFO] Removed old GPL file..."; \
>>> +                     fi; \
>>> +             fi; \
>>> +             sed -i 's|#include "ps7_init_gpl.h"|#include <asm/arch/ps7_init_gpl.h>|g' "$$TEMP_DIR/ps7_init_gpl.c"; \
>>> +             echo "[INFO] Masking GPL unused functions..."; \
>>> +             FUNC_NAME="ps7_config(unsigned"; \
>>> +             $(call COMMENT_C_FUNC,$$FUNC_NAME,$$TEMP_DIR/ps7_init_gpl.c); \
>>> +             sed -i 's/^ps7_debug(/ps7_debug(void/g' "$$TEMP_DIR/ps7_init_gpl.c"; \
>>> +             sed -i 's/^ps7_post_config(/ps7_post_config(void/g' "$$TEMP_DIR/ps7_init_gpl.c"; \
>>> +             sed -i 's/^ps7_init(/ps7_init(void/g' "$$TEMP_DIR/ps7_init_gpl.c"; \
>>> +             sed -i "/For delay calculation using global timer/,\$$d" "$$TEMP_DIR/ps7_init_gpl.c"; \
>>> +             sed -i "/int\nps7_config/,\$$d" "$$TEMP_DIR/ps7_init_gpl.c"; \
>>> +             mv "$$TEMP_DIR"/*.c "$$BOARD_DIR"; \
>>> +             echo "[INFO] Moved new GPL file.";
>>
>>
> 
>> I am not convinced that this is good workflow which should be wired via
>> config.mk. XSA is not changing and it is pretty much preparation step. Obviously
>> if you develop new board it is changing more but then it settle down.
> 
> I have a different experience or maybe (maybe) misunderstanding.
> XSA is bound to the PS setup where the AXI master slave
> high-performance could be changed accordingly.
> Based on such even the same board with different user and application
> would undergo a PS reconfiguration on bits and flags.

yes/no. It really depends what you are doing. Definitely you can have almost 
unlimited amount of different configurations working on single board.

But Xilinx has also drivers which are able to change/update PS/PL interface via 
SW without really a need to change ps7 init.
> Based on such a background Board X will never use the same XSA from
> first place even if it finishes development on party A.
> Then party B, C, D, E etc have its own design but the same model dev board etc.
> Remember this is socfpga not soc only so the fpga is what will change
> and of course argue may say that leaving AXI channel on is not
> harmful.
> However, a clean and proper system should always set up the required
> resources and turn off those which are not needed.
> 
> So this said agree and disagree happens.

You have initial configuration which should work out of box. If you start to 
change things in design tool you can use existing prepared structure or create 
own folders and do things there.
I never had a need to allow users to blindly download/use XSA and build SPL
and hope that it will just work.

> 
>>
>> I think it can be nice script placed to
>> https://git.u-boot-project.org/u-boot/u-boot-extras/
>> as your workflow patch which you want to share with others.
>>
> 
> I think tools are global space and not board specific areas for u-boot
> and as mentioned the XSA handoff itself will always require the same
> board
> but different designs and users.
> 
>> I can't see any issue if you want to place ps7 cleanup script only to tools folder.
>>
>> I also don't have a problem if you update Zynq documentation to describe this
>> preparation step better.
> 
> Placing it in a tool and completely removing the flow of .mk
> completely breaks my original idea on how soc-fpga should prepare the
> u-boot.

I would like to avoid soc-fpga and other alternative because that's not name 
used in connection to AMD/Xilinx SoCs.

You have a flow which you like and that's fine. Feel free to create your new 
folder in board structure and if you like to have automated step which extract 
zip and copy gpl files to right location that's fine.

> Meantime I fully respect the comment you made but I still disagree
> with the tool placement point.
> Which it is sad to say
I am just saying that I don't want to deal with xsa for xilinx boards because
I can't see the usage of it. For evaluation board in current form ps7 init files 
are stable for years and I don't have a need to build/extract xsa to get new 
config and trying to find out what has changed between different vivado versions.
There is no description about new changes in ps7* files that's why it is hard to 
justify why new changes should be updated.

Structure is prepared for evaluation boards to have something to start with.
If you are playing with it you can rewrite current files. Or you can create your 
own folder.

Thanks,
Michal

