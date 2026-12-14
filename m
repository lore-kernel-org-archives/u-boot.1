Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F7A1606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 15:58:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qMZs5/tA;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=lpXoEdNZ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 62AD0608B1;
	Mon, 14 Dec 2026 15:58:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DYcvDI79NczQ; Mon, 14 Dec 2026 15:58:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 61B7260851
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797263919;
	b=KvYBL9XmDDCOUz14kIn4Jx9HLlLgwRjdx7Tk7lkGm2zLjmgTOD9DrzHoqEiuyhmQNfNQ
	 1xd0l1GydZ3ar5vl6pdmH5WWubnBOLgvA7tA7QRuQlkE7TSJ4JHNohG2i0n4XjQfRJuLX
	 GGTEmeFcDKBa2mGOqGr8ET/O5sNp5U9FTqQKHjX7irXxt1cwzqooRbZkTSDewdnrVTDiM
	 3aYb0WmNsdAxPZFfM9gnG+B6rJbMlQh85wUc0Mi17oucFSD0zxNH3VMwe8OhT1Jcq5EyE
	 5S/FFCf9ZuPN5JqTRNntt4DP7JaKY85X62RNhrweDt5pzeeioT6eWM7D/TQTyC0DiHA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797263919;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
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
	bh=c8npPnZr7RI1KGB8+kyQUKzjKmgxVMkhWhQtt5CYntg=;
	b=fQWJ+96BxPYCieeO/V1Fv9zJJulCxsKlYfUtDGejftzzskjjKRueknZSYBU7iOtBzt0O
	 Lz2CTpYkJNM9Xh3g57ISXrSGxUiWhhMJ1uCwShNy1ewAyKPgAG/BZURARRhPxKPYa7FEU
	 SqoJEbHBejqL5JfCBFN+zUMmphBtGv6MtSqctwqssW1g1M97mYR5+ecnSGN2DX/uDOMj5
	 1cXEcCW1arlafI3eetHkI/BndMw5KuBCbigBCjP3CdQ/WgjS2pea1SerwHzL0DO8jE15R
	 6RHfrkOoWCH2pTFsisA4PkNme6oaJgdfa+wToHaxb92dU8gdGatzp5OPVsoK67wc1GQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797263919;
	bh=c8npPnZr7RI1KGB8+kyQUKzjKmgxVMkhWhQtt5CYntg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qMZs5/tA2dp0N6YCI2CSoysGfwMk9OfXz2TBwMqXT6aF06/UYt7mu9YkjP3jO1eq+
	 K+Tff3RXB8JnZNKQHvOEH6bM68cq4oEcXiI88m5/7QL1xJSi/jENfZnXqpbjCDxf9N
	 RLuQtT3+gW7wKZ6Kwt0PoW35rM7abw9rNIXkK+MLcdH0r+cudpRqB767zHKy7Q2uIn
	 dEfpNARkKOoI3JZrMcB9Bx8imCPPdNZgJoZNORw0A2JDT0ATUBDmsoKGgvHt4unD7X
	 29I2grvBZQ+WmCnoWo/C/lERt6qr+qMo+Lwh/2y7N7QQhpKQnlOG0l7sZk0f0rNLHm
	 lFwrTD2WJfUcQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 61B7260851;
	Mon, 14 Dec 2026 15:58:39 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E6573111
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 15:58:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CAE8E80D05
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 15:58:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wKxQSOwVG23e for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 15:58:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0706580E96
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::6"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::6;
 helo=am0pr02cu008.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=lpXoEdNZ
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazlp170130006.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::6])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0706580E96
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 15:58:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c8npPnZr7RI1KGB8+kyQUKzjKmgxVMkhWhQtt5CYntg=;
 b=lpXoEdNZsVtnz/BqTKHYdcZO3BpLGSWN+5i9kA1mAJ156woDoqWcGI/pOYRBf0mkymMzGJfEq+PFWIr6a5Ub+ykvPMWEFb5vlyuKr3duzYu1mgq2vgApxEuoHkG7ETUZoOFPomWwuJ0REiWJr8MMkPHyuXr2nuxjrtavtMSkBuA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by DBBPR04MB7690.eurprd04.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 15:58:31 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 15:58:30 +0000
Message-ID: <52cfdb5a-dbd3-45bf-9710-a601dd980646@cherry.de>
Date: Mon, 14 Dec 2026 16:58:29 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1] COMMON: USB_ONBOARD_HUB: Add WCH-CH334(x)
To: Brian Sune <briansune@gmail.com>, u-boot@lists.u-boot-project.org
Cc: Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>, 
 Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>,
 Alexey Charkov <alchark@flipper.net>
References: <20261206091627.3296-1-briansune@gmail.com>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <20261206091627.3296-1-briansune@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VIUP296CA0083.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:349::7) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|DBBPR04MB7690:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8370253e-3b29-4936-9ced-bc898a1fdbf0
request-id: 2b5c2597-55a7-4a69-254e-08df59fb1941
X-MS-Office365-Filtering-Correlation-Id: 2b5c2597-55a7-4a69-254e-08df59fb1941
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|56012099006|11063799006|261009223027099003|18002099003|22082099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: CvMJAf3B7YFRc6RePBR9dGtg10o0lpTWTo3CGfNezwB72BIisVOPrKViLvrSmgPJ7bthpMUYh/uOKcGSk2vKCupqCOb3iJqC8iMbR3YA8mPi+a6fAcDtpcJVXM1eV6yHtA438Jh5mYNPYsbRsS8xOv45wL9j5Mb2/EFZrkH9go2ZzxgU/yp9oEk51zpGGwG5uCCSv4WOqfSDeeXXEi1ATCwDCx12ZxXZ/4BJVwRNRJ2jx6WFeziXSJsRviiWegGOc1AlGYU0i4qaSFYtb09skUFxbanE3Y3wWEDJH5f45TMwajWTchfSdcvcN3suOAZ9UFNEql3alfsT4esCEJUghQ3hJCgXENN6S/E+ivh4ku3hRnaM/Ahi0fi2zxbhjtvTU+RS+GKEOm0ZznXZSLj8+be8bRe5SNyzFeEvhBYB8aQjldItti6T2+2QiOcorWE7m2twHdGPbjp2EvW5G7M1d97e9Vr/2eURC3unFgJB+1/Rt3wMgsSWuCoEKjPawIMfk6T68AdfKX2UAW/Rldus/+ZSV6r5kVBEqjk2glAf83GriLDtdvUhNUx0Izr3mEPiOi1LXbSU2rZPl1/eIEhrIFI+cBwrl93lY/kXFhJyGcgnsiQwPZFn+yyFRX8jp9ZU
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UmswTVJuL25KU2cvQjh3dDg0N25rcS9RM1F5T3ozQWliNjQ0KzFsbnJzTC82?=
 =?utf-8?B?dGs0V0NlUGNoaG9hd1RpSEcvTEJoZUcyNklra3Z6b1ZHS1R3ZGQ4bjl6Zk9x?=
 =?utf-8?B?NEY3WVZHZ3kyckR1RXBybmlKTm9rdVFsVGduOGsrekpmWmozWXlZVS82U2JD?=
 =?utf-8?B?TnBDMCs5RmVTZGIrR1Z4VFRuMTZBTFA0MHhkTE13ZjN1clBWeWlsa1RtaXZk?=
 =?utf-8?B?SXZtalFNVUZKMkhEaEJQYkU2R0t2aFBWWXQ5MkdLdDVDY0t2Mit3bjN5YnJ0?=
 =?utf-8?B?VGx0eFdGM3RmREZUTWVNNElTSGU3bitkdjNrSGZhVnRSQ1ZNSDhPM3VsRCtK?=
 =?utf-8?B?cUJhZFpzci9XQldFa0ZqaC9IWWE1eTNEcnBUb0hDS2hSZnROWTFLVGJFcFdH?=
 =?utf-8?B?YWZ0S2cwM2pmdW9ubkJvWGloQzlCc2Y0d1NGenhUNE96Z3ZURUZIWGZZMEJM?=
 =?utf-8?B?MGFVaFc4czFCOTlJN2NiNS83cHBxUE9vczdxRURKbStlMnFJbHBjUVQ0dnp0?=
 =?utf-8?B?Y0JpZzZPOWRBRytUbDNPVnFlZzVkK3hRZ2xBdnRBOTRBQUR1WFlDWmk1TFh1?=
 =?utf-8?B?QjIyLzBaRmF5cGxiQ0pJYkIvMDFwc3E2eGJWQTgvTVE0SldjdVZhTjB4UWd4?=
 =?utf-8?B?bTZoUjlpVUwvanBLYWJPZU94ZWh4RVk0Y3drako5Ti9NMHh6K21pbkVYa3RB?=
 =?utf-8?B?V3dWbnF1cE9WaUpjZFhhWEkxeWgxMklpb0twbWtneFBQeCt0K0IwVGRsT3Z4?=
 =?utf-8?B?NHJMSzBDeWk0SkhrUjRndUlEaXk0UVk1TVdudCtWaTBNaDJSRWR3Wm95M2Yz?=
 =?utf-8?B?bWc1a05XSW44ZXhGUEhncG81Ym15RmpCTkhPczh2VlRRYit2U0FtQjBYVnUy?=
 =?utf-8?B?TUJsa2QvZHQ3T3lLMGZRaFdpc1ZraFlPVEFoUWxKZGRiWVRhWEdyT3poMkJa?=
 =?utf-8?B?N2pKWkFrWktiYTZLNy9GL2pIRStEUms1KzJOS1c5Q0JTdTNSQ3F6ZGt4ZWUz?=
 =?utf-8?B?d3ByRmhpVWtDQVVoblNZT1BnZGZkTnVSR01Fcmhza3FrZDdrNW50QkdBSmNS?=
 =?utf-8?B?UGVzNkZqVGtoczJkQ3hvYmdibWNCQWV3djVqL3YwclkvcXlCNlpEQ2hpZy8r?=
 =?utf-8?B?dGNTSDdabWxFT2lpS1lkdlZsVW9zTDJnK3BrS3kyMElSQTVMbituZlphUGhw?=
 =?utf-8?B?Sm8vRC90UndldHAxK25yRXF1a2R2clcxRmllcEFVeC92S0puWXZsaFVzQXZ3?=
 =?utf-8?B?aDRTRTVzSkhJb05Td29mZmhzdVA1czdXY2FmR2lzbmtXQ0FTZ3ZyZFk4WkFp?=
 =?utf-8?B?VVJEcEw2MTJyNUp0RzZjaUF0bUo4MW43ZGkvQm1YdEhXRFo5RC91Z1VnblNn?=
 =?utf-8?B?bFd1anpDZWpZMnY3R0h5djJwV0VNd0R3TjRLY0ltRitocUhubWRQbGh4VFB2?=
 =?utf-8?B?T0RDVktzL1BlaitBNFdybWFPaFF4djVxLzlreVJBcFAvUUlocXoxdUNKZ291?=
 =?utf-8?B?L1hybi9JYzc4NDFuUW1VRUY1ZWc4RmNFMGs2YWpraXpQd292VjRrTG12Y0dz?=
 =?utf-8?B?WEcxSE1qZ1pQUTJFRjQ0RE95Ui9OdUh1V0JrK0hpT1hEUytPSDdTT1ovcVho?=
 =?utf-8?B?VzFveDNKRmtUUFhpUVlpeGE0NGdIWDBaWFU4WGVIR2duMEFNWmw5b2haakdZ?=
 =?utf-8?B?b2xSRlBMTi9BVVJtcjBjVXhxS1JGa2NTUDlkWXJzUWQwdFo2VGl6NExaTjQ1?=
 =?utf-8?B?QUc2WmV3OTlmMmd6cWx1ZzN2WkZ5SDlCYlBUOFRSUzB4WW1FM3pqNFlzMkZq?=
 =?utf-8?B?cUtGeFVhV2VFQTF2MDBvUDdUcVVxZnM1L1AvbEFaYnZaNjNWM1hib2tjSDRx?=
 =?utf-8?B?QnY1UTR0ZHYwczU4ZnZWdXFVYmxBUjhuZkRya0tRT0tQT2o0SGtOWEM3Qk83?=
 =?utf-8?B?ZUtQWXVGaWIwSnVXTUNpSGtLWjhWVEtiejVjRlo1NGtLamp4enBaaFl1akp3?=
 =?utf-8?B?ckRoVU5aRXFDaEpYQ0lnWEpuOWdQN2JhYldNZFZSZ1RTQWpRUDl4dWM2bk1p?=
 =?utf-8?B?bTJGQUQ5REVWTzVZemRhZ1lRVzdsb1lLWXJzN0lwV2IwdW1TalQzakVYWU44?=
 =?utf-8?B?VHFBSEhRTTg3elVJMmk4NElsVm9SQmNnTmliYklkTTZUckVOSU1IUVA1bVl4?=
 =?utf-8?B?ZGRKN1lQdk1VZ2ZuR0NibjhRWjFnWEZRQUZ1YjdLWlpVdWtaMzZkdHVjeUh1?=
 =?utf-8?B?R0d3dk1vTEM5eFNIUU9CdGV0R0ljTmlXTlBLRnJhendwK3R1d3VadEl1a2VX?=
 =?utf-8?B?dy9md1FKUC82T2VoQVdLaUNrS1J0UTRVMHh6dFFyMUhSWC8zWm81Zz09?=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b5c2597-55a7-4a69-254e-08df59fb1941
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:58:30.7266 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wIwvUMM0s7tv1806rXFplYITrOhkj2r1j5pjw8LzeSlPbfa8dsAIV9ISoaGTOABnmHUSAbK/1hyEp6d3q9c1lGie8aAL0izY1RCjilEO+LI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR04MB7690
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Brian,

On 12/6/26 10:16 AM, Brian Sune wrote:
> Add onboard hub supplies, reset for CH334 variants.
> 
> Suppies naming follow datasheet WCH CH334 [1].
> 
> PID_L in datasheet only defines as "follow mode" and default is 0x91.
> 
> [1] https://www.wch-ic.com/downloads/CH334DS1_PDF.html
> 
> Signed-off-by: Brian Sune <briansune@gmail.com>

For reference, Linux kernel commit fa3bb5011f33 ("usb: misc: 
onboard_dev: Add WCH CH334 USB2.0 Hub (1a86:8091)").

Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>

Thanks!
Quentin
