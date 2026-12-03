Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB63606A32F
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 13:09:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CAGtIwzr;
	dkim=pass (2048-bit key, unprotected) header.d=kontron.de header.i=@kontron.de header.a=rsa-sha256 header.s=selector1 header.b=v0MCqzjj
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CA53F860E2;
	Thu,  3 Dec 2026 13:09:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ap0blRF6LM6G; Thu,  3 Dec 2026 13:09:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8BB128605F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796303394;
	b=Flq/MaCnIcQhogzt5DCwxfmHfdZBxX31rBrK517O6w8BChG6qcLQjacWnK0ACqlZcPNE
	 P8KnPeWM0Ixyon1bPHQGQgGhh7saJeTvkuyGPaSXi9KBHAs5c+x99zFbn1t5TgtenwxyZ
	 1pHHbQC6vHNUv66sFz0jAetUQkXsm8+hnZQGi3KjEPOAkHOv5OvSRQkXJFhVBE6q3fcun
	 p55HFhj3LF8xQwKiEb+S8g9XtRm9sPvsjg0uBTChdAlNRq2zAa0TK486TIPA9RXBe4N8S
	 COFUUGPx4oP9gZ17cmSHp621E3f9BY2bRXF6coftlh5jpRVUfF18xFIgxQDseMyOs1Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796303394;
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
	bh=gInc921jOGjNiqnuu6Gv+3rxitGzufWz/7QnBkjKVzs=;
	b=T/mPl4qCAoRFwWCl0isS7OzyPpWUQSduLt9V3HXPiq50RT7/B6tRGvgnRzd7qL5L2Rkk
	 GXz0t32YjHRQjy0dRHn+2eRHruzmnV9x9q7QaZqtGyvA7c5DuHKf7cpKSgAX5H9/AMd8t
	 9eYlSBUfKDqTH2w2fDXD//HVAmNxmgkBlsCdlXXsiiXNU4YXWZ6tWXd2DTiyp7OgCkArZ
	 nrWWidUUgHsWfMgPYTkP7xzBHry7UE1ZZxzQUiJldv1awnRrxId2/nLt5qgOXLdDK+545
	 nQZkEhSvSVInCvK7CN2zwaMb2vSstcc6mr0NzbZxY664RjC5XpP6GnszkTCatrso4NA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796303394;
	bh=gInc921jOGjNiqnuu6Gv+3rxitGzufWz/7QnBkjKVzs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CAGtIwzr9Xn5BEn4MYokzoJwodjE+CNde00iGYbXq+V3a8afF8F80kmidZiB1SldR
	 hIvt1+7v/zxiQfIeutOq/XsDzNv4gxuM75M9xOS9HdGgEeMddDpHRl4ykT1oFPadVQ
	 +3W+gt5NQbtDMdPGepM/xd52UDNQUP7htiM4zwHUPW0KXSqVsta/o3CaKa8PEeTfl7
	 8taCRz+zVi6DOObylyvRLX4nbjH9+YTG6Ug606rSl62N1jtfU+MG9KT/AuDZZNKshL
	 TE8EdLpf461lyfOQBIO2TLqopT/VGO+Lf3lWomXH+ZUQyyXFrhsE4py3IXZHWTZRb2
	 Ibgkbja90Xtug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8BB128605F;
	Thu,  3 Dec 2026 13:09:54 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 356042FF
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 13:09:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 25F7540A2B
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 13:09:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ERPtizGV5KYd for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 13:09:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5F6F140A11
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c202::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c202::7;
 helo=gvxpr05cu001.outbound.protection.outlook.com;
 envelope-from=frieder.schrempf@kontron.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=kontron.de
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kontron.de header.i=@kontron.de header.a=rsa-sha256
 header.s=selector1 header.b=v0MCqzjj
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c202::7])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5F6F140A11
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 13:09:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kontron.de;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gInc921jOGjNiqnuu6Gv+3rxitGzufWz/7QnBkjKVzs=;
 b=v0MCqzjj9rVbmgU1jtyaFtcT5R+ae9n1OZQ7m0dJLaUVgZoq/mk36uqBfc3llHrddPIv+L5YGQiV7KQ2SFP69G5ZLFk0m7OPvcdEhQyY8k0J8rmXJopnCu+RZfcswWc08asE0eKyF9jvl8dDwbStTDsLf5RrDjBvsS96zFkw9wIyc76VN+m9bLJNMWBC8LyJ2hSDS4QqcvxZqx9Msc0T9Y9yglpibFW0DjtLySxmT91iOPYBwaf0d5nSVYpTQJdq1c+lin6IirZlR5hIMVk3HkcDn6qp+SK0WUnchL+b6EYgNVj1wivJr0PwvsFeb0NH62b/5K5rPo/k2Gmz8rbk3g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=kontron.de;
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:1fb::23)
 by DB9PR10MB6522.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P;
 Thu, 3 Dec 2026 13:09:38 +0000
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22]) by AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22%3]) with mapi id 15.21.0709.005; Thu, 3 Dec 2026
 13:09:38 +0000
Message-ID: <6505fcee-843e-4b41-bc33-bcdf147498fd@kontron.de>
Date: Thu, 3 Dec 2026 14:09:36 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 00/11] arm: mach-k3: introduce basic support for the
 AM62L
To: Bryan Brattlof <bb@ti.com>
Cc: u-boot@lists.u-boot-project.org, Anshul Dalal <anshuld@ti.com>,
 Vignesh Raghavendra <vigneshr@ti.com>, Paresh Bhagat <p-bhagat@ti.com>,
 Swamil Jain <s-jain1@ti.com>, Udit Kumar <u-kumar1@ti.com>,
 Chintan Vankar <c-vankar@ti.com>, Apurva Nandan <a-nandan@ti.com>,
 Siddharth Vadapalli <s-vadapalli@ti.com>,
 Manorit Chawdhry <m-chawdhry@ti.com>, Shiva Tripathi <s-tripathi1@ti.com>,
 Hrushikesh Salunke <h-salunke@ti.com>, Neha Malcom Francis
 <n-francis@ti.com>, Andrew Davis <afd@ti.com>, Peng Fan <peng.fan@nxp.com>,
 Tom Rini <trini@konsulko.com>, Dan Carpenter <dan.carpenter@linaro.org>,
 Simon Glass <sjg@chromium.org>, Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Aristo Chen <aristo.chen@canonical.com>, Daniel Golle
 <daniel@makrotopia.org>, Johan Jonker <jbx6244@gmail.com>,
 Francesco Dolcini <francesco.dolcini@toradex.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>
References: <20260804-am62lx-v4-0-01746157643d@ti.com>
 <260a4db7-8cff-402f-80e6-ea8b2fb93148@kontron.de>
 <dd51d5f9-b83a-4b28-bea4-03670f26c485@kontron.de>
 <20261203120611.k4x47ieifvaaz3gz@bryanbrattlof.com>
Content-Language: en-US, de-DE
From: Frieder Schrempf <frieder.schrempf@kontron.de>
In-Reply-To: <20261203120611.k4x47ieifvaaz3gz@bryanbrattlof.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR2P281CA0047.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:92::14) To AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:1fb::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR10MB4277:EE_|DB9PR10MB6522:EE_
X-MS-PublicTrafficType: Email
client-request-id: c22f326f-7b62-4971-b418-ed69526c7498
request-id: 4541ae52-edc5-4637-a7b7-08df513eaf50
X-MS-Office365-Filtering-Correlation-Id: 4541ae52-edc5-4637-a7b7-08df513eaf50
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|366016|1800799024|23010399003|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261021121427099003|261022105027099003|261028144727099003|261021135927099003|261022075727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: LlvdfGYhx/XuF7r9DI7BRzWqDrl8oat6NXNYOmYHgQA1CjD+DcWCRRDc6FoXr/ameLnjqjbhSqY2HPmuJhkwggdMOkm5X57saXGRVvRntKDyTlnavA7inWn/NNVbo+/YISupu3NKOz+yOnYseZ6Y3l8BhqCKDT+GrQoF0cL/aHW+Gz+AMy/XARZZLrocDj740vuq27xm+oMbGXNdUjtR/+fVI9IEM5ORpDtucYlOH3emfDh6mbYR/ynYCg6g0NuUqIQx4CyATmcroRwTfyM6MQ4QJP3ZFlMwfGzS1QENyvyh87ERXTKsKhmzM1nD+gRTNqJZ8a/BlPXIgz6aEmKXBaoCqA4OquaEMwugcQRGirODP+RRlgtUUoIve3NuudGxJso8zLSR0I3LGR49iUMezwvX8OTX/27Pw3lBQJL0h+BaUOqWJgJoEsM1xGinM+GlFdIf1wp4e5CRkFWMknOxbUfsjLajLlRF/OwVQDbsMcIe8UqsEWlow+cI0N2o6sDmvrlElfccwD2bQa+qYUBOR/LK7vN1sASHmfnH5yTfaxF4YSOIAo5iXjSos6m8gNdiwXxXdXgXph6HPkpsHBSRLtujhxI4gT652hkiVgwfDsT6/d9xKcRu4skUuqJFuvFb
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261022105027099003)(261028144727099003)(261021135927099003)(261022075727099003)(261026140227099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UHBENm5naHFDSUVBQ3pMTmZqZXVkRmZsRTRBN1lRUnBHVE03OERZYUh0Mlpl?=
 =?utf-8?B?NE0rWUdmYmZRMVBNcDc2ellZWWZnaFZSY1QrYlBod0N3M01BSy93RGVjR1VN?=
 =?utf-8?B?Z1NYWVZrcFY2ZUlTNWc1MHlSeXozd2JJTkVobHJZWnpUdzlvdUF4eWZrQzQ4?=
 =?utf-8?B?TkxRK2tNcXdOSDdTT1d3UmNackNFVUZGTG9NT0hhcEdaRVZZdXdDbzZPOGJS?=
 =?utf-8?B?RytYU1dnN0RiVlRqQWs1ZDRRZnNyK21nUk8zbUZ3aFhkMFFMZ1RUOFZXYysw?=
 =?utf-8?B?ZTVORlFqdTRTd24yeCtSVmFtbWxDZmFicnd4VXlrdUZnVXhTcmdnNUdPcmtq?=
 =?utf-8?B?NitHU2N3M3BBamlNSTh2ZjJkaFJNYzRVZHlGQ1BiVEl0dU4wazBseVE4WjJ5?=
 =?utf-8?B?TVVVcnNlaXFzUlRSSjNibnk0akVaQS9MNW5ZTWNaaERIU0Q3djZCcUJ2S1BE?=
 =?utf-8?B?V2NpSDRZMWlyS0NnaVpzd1E3c1FHL1NCYXJRUTdyVzdCd2JGeEJLTkhqZmJy?=
 =?utf-8?B?eEI5N3VEQUlTK1N5c3E0NGtUSjlOMGFHWm5HdXVBOE9uRjcwbWRjZ01QMFRm?=
 =?utf-8?B?SU1LTTRHZHd1RkpsNlE3QVdxditjNW41Mm9tTkcwdHFnbUp3THYxN3oxVWJI?=
 =?utf-8?B?M3IyR1AxUTAzZlNXN3FDOXJ0K2ZzelRnbU1oT000dmJ4b0YrSlE1S3pJRzFX?=
 =?utf-8?B?ckFXWVpjNjdkbjFQclpqWEMxZ2tTR2psbzFTSDZLZy9iYjNxY3R4TlY3YjFi?=
 =?utf-8?B?S0xSSGFGaXFEY2lyUGhQZXF2Z1ZvRFRZdWs0WE5IRGEzcUVHU0xUbEIyWlJ1?=
 =?utf-8?B?a3FvQkQvWmdHZmkvam1aa3liL2FncVpGS05lK2sySURmOGJiOExXL2JnaS90?=
 =?utf-8?B?N0txVGVzaE1NK0I4S21tMG5pdXcvZ2Y0UlA0QTdjeng0R1A5UG5vNE93QVVo?=
 =?utf-8?B?azV4M2V6bUdmeWdKNFhOaTVVRFl0bThES0lZdHdNc2FmSjdrRWVjVm9sN2J4?=
 =?utf-8?B?WlAzendiT1lvRzZUdEduMVdKVnlwYWpNWkxaNU5OMU9zaXpEU3FVM1BpV2Y1?=
 =?utf-8?B?cC9ycFQ2NDJXQ2JyRENHano2STl0aWRvU2s2REZIL0kyb3RsN1MvL015YUVh?=
 =?utf-8?B?VmVFRU5WenN5NE9XVlVMMXBRdjA2S3A0T2dLM2FWdTdjTXMyN3V0Tlcvb1Zn?=
 =?utf-8?B?MWZOcUh3NWRJcStRRFozdjZ3MWVMSlBoQ0xkSzJHWGlXRUc2U1BGNXhNd0ZT?=
 =?utf-8?B?NytlZzR5aURyazQ0L0U2ZGRuSTBEcXBRT0dSbURLWDFsY0JtelVzYzFnRkov?=
 =?utf-8?B?cnpiS1dIWEUyTnVTTmtEVUl4d0NFNXpPeGZpZC9PR2UrRml0b3BHTmdZam9F?=
 =?utf-8?B?TnlkdmJMZ1JFWERFNXA4S2hFeWQ3WkdvRnBmZ0pNYUt0NURVYi9PWGtEa21v?=
 =?utf-8?B?T21DcHAwWUloL05EUTdlVytLSmJCbzZRSjZ2MnNZNW1yRWlrdHNyd0lkUFRv?=
 =?utf-8?B?bWg2SmlvTnFsWTJ1TEZTOEdRQ0F0TGZBK3hvTUJ1ZERORTNLQUhHOWExdmNy?=
 =?utf-8?B?S0lweEozM1NmNi9EUWhHemF2ZkFZZ2hORVlTU1Z1eXN4UzBKZlQrZDZPU2di?=
 =?utf-8?B?WDR1QWxFNmcvR05ZWWZwZXh5VVhJaHRnWHUzL2hZNHduQUFUZEUvODJuSEVH?=
 =?utf-8?B?QmlkaVhIMmNYL1VtbFprcThDeUg5R2RUREg4RkJNUFpkbFp5K1RBYTlyTlZV?=
 =?utf-8?B?V2gzMTk0dEpjenIrckJoN0NMekNYNlI4bVhxekx2ZHRKeXFaaU5NWGxSd0ZU?=
 =?utf-8?B?c2ZzRnRmVVl1TENhMlZGbFZrZnBsTkdqKzRibVh3emlEOWRKYTh6WGp3czY0?=
 =?utf-8?B?YVd1WEp4ZlNlZ3pacy9EMyt1WjVzOTN6Wm5SdlVJSjUzZHlEa2htSmxSRUVD?=
 =?utf-8?B?OW9Id0M5ZzdrUXhpYkRQTk42S1EwUjFyRWxIN2Q4OVNVRUI3dDMzZStpYWxj?=
 =?utf-8?B?VzhOaFFKN25Eb0JiWDJpZnQ1V3Vsdmx1QVVGVmxBNWhZWmtFM01GQTlRY0ov?=
 =?utf-8?B?QjlhcWNmWUN1amQ3Y1ptZ3RqaVRqNnVwWGFEOXpBd2N4SzJtZmdyZk43UjUy?=
 =?utf-8?B?a3FMLzI0d0tJT2NIU3FNYTlLOGc4d0c2d0RVdXYvODE0NXhpRjlNZm5GSDJQ?=
 =?utf-8?B?THJ1bTJGcUVKYkgzWGJJb1pSeW9kZ204VXg3U04zcjR2bkJrNmN2RU5YbWx1?=
 =?utf-8?B?TjdXOW5xblRYK3ZrV1MxSWd2VVdKTWFFT0psMVhEU3g1aVVjemZlbnZhazJP?=
 =?utf-8?B?WDNWTUh0Q2xLNmRlRW41UU40WUNLZTVLdklqZDFLUlVCVEdxY3RaWU5sR0JC?=
 =?utf-8?Q?CapCTnUipbw3Xj14=3D?=
X-OriginatorOrg: kontron.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 4541ae52-edc5-4637-a7b7-08df513eaf50
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 13:09:38.2744 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8c9d3c97-3fd9-41c8-a2b1-646f3942daf1
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: R1K1YzB53edUKyyGS3yjQTj9sZwTzhYvmpNeSsdZHhEUB7wC8ZGU7Lv6k7RZt7uRMxo6WUhZMcrdWAMTE+0ISrTPVITfsHBeli4P/cvQFG0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB6522
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 03.12.26 13:06, Bryan Brattlof wrote:
> On November 30, 2026 thus sayeth Frieder Schrempf:
>> On 14.09.26 13:01, Frieder Schrempf wrote:
>>> Hi Bryan,
>>>
>>> On 04.08.26 23:54, Bryan Brattlof wrote:
>>>> Hello Everyone,
>>>>
>>>> This series adds the initial support TI's AM62L SoC family along with
>>>> the AM62L-EVM reference board.
>>>>
>>>> The AM62L is a lite, low power and performance optimized family of
>>>> application processors that are built for Linux application development.
>>>> AM62L is well suited for a wide range of general-purpose applications
>>>> with scalable ARM Cortex-A53 core performance and embedded features such
>>>> as: Multimedia DSI/DPI support, integrated ADC on chip, advanced lower
>>>> power management modes, and extensive security options for IP protection
>>>> with the built-in security features.
>>>>
>>>> Additionally, the AM62Lx devices includes an extensive set of
>>>> peripherals that make it a well-suited for a broad range of industrial
>>>> applications while offering intelligent features and optimized power
>>>> architecture as well. In addition, the extensive set of peripherals
>>>> included in AM62Lx enables system-level connectivity, such as: USB,
>>>> MMC/SD, OSPI, CAN-FD and an ADC.
>>>>
>>>> AM62L is a general purpose processor, however some of the applications
>>>> well suited for it include: Human Machine Interfaces (HMI), Medical
>>>> patient monitoring , Building automation, Smart secure gateways, Smart
>>>> Thermostats, EV charging stations, Smart Metering, Solar energy and
>>>> more.
>>>>
>>>> Some highlights of AM62L SoC are:
>>>>
>>>> - Single to Dual 64-bit Arm® Cortex®-A53 microprocessor subsystem up to
>>>>   1.25GHz Integrated Giga-bit Ethernet switch supporting up to a total
>>>>   of two external
>>>>
>>>> - 16-bit DDR Subsystem that supports LPDDR4, DDR4 memory types.
>>>>
>>>> - Display support: 1x display support over MIPI DSI (4 lanes DPHY) or
>>>>   DPI (24-bit RGB LVCMOS)
>>>>
>>>> - Multiple low power modes support, ex: Deep sleep and Standby
>>>>
>>>> - Support for secure boot, Trusted Execution Environment (TEE) &
>>>>   Cryptographic Acceleration
>>>>
>>>> For more information check out our Technical Reference Manual (TRM)
>>>> which is located here:
>>>>
>>>>     https://www.ti.com/lit/ug/sprujb4/sprujb4.pdf
>>>>
>>>> Happy Hacking
>>>> ~Bryan
>>>
>>> What is the current status of this series? I would really like to see
>>> this find its way into the main branch.
>>>
>>> Thanks for your work!
>>
>> Ping! Is there anyone at TI who feels responsible to move on with this?
> 
> Hey Frieder
> 
> I started to split up this up into smaller patches to help get this 
> merged but yeah it's half finished. I was able to allocate some time to 
> work on Anshul's patch[0] this week. After that the base support should 
> fly into -next fairly easily.
> 
> Thanks for following up on this series. 
> 
> [0] https://lore.kernel.org/all/20260804-am62lx-v4-1-01746157643d@ti.com/
Thanks for the update! Feel free to add me to Cc for the upcoming
patches and I will try to provide tests and reviews if possible.
