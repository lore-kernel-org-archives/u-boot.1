Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ECD0606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 07:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bRPgAGqA;
	dkim=pass (1024-bit key, unprotected) header.d=mysnt.onmicrosoft.com header.i=@mysnt.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mysnt-onmicrosoft-com header.b=Vk016U0D
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4DFA440AB5;
	Wed, 23 Dec 2026 07:17:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l5z5Y9Ti0mH7; Wed, 23 Dec 2026 07:17:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3365540AA6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798010226;
	b=VvluThFCSsMQhYxE6GN3vkNxCa+Chb0N6/L+IIldUFCcSaApFXSdKFXWrk5cKHkNCHbV
	 N8uLzh1nZ8ppZjOMUrkKsg0lseQUqdNyEOg6eWOcPiD0y21jpqbjq0U4HGpfbCww4o9Np
	 fhX1O0pXv2EpJZF4K8PcDEtITfvjf0IG2DH3IF0eYQiCQM4Ecp//gtdScVE3m2UTR0rTV
	 02QRbriPfK0OJbtbrPXW4qd14HuZiVenU540QM9dOz5YFM8ZXYKI27kRbwzxsL2oHoTWB
	 kbqWf37vewdMrkVWEHOKc8fyKoYDcc3NFsKPARBEuJqxgsseCGfNL5LJgvlKPFQqyqg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798010226;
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
	bh=fAvR6Z6xDG9UPTCAISlYsZxjPHNpC0QojOjfIN+XZwU=;
	b=Yj9jPYlMyf/LCX8HMsAdGLeRqSjVlTRXhLRm9iXRGK71nyx4WilAVSUmjPgxtailPeyt
	 jN43EYHROPDGXxCN1ikgAhgTNe+l+2/3hx1BOYRUyh+5cMrxEzX0b6k6rsEP47c8+0/hP
	 OISFWFrBZovEhzxG2rHlKKsssTwPtaH7lnjw+haSTRTfqBTFVKYqXk74dEUeofTLwV8T/
	 FkSeFbD63yohBkHjpL5thtTiflhseBYqfQ61gZjG+Se0ohAA3MDeU6ytRNfZ3Iqf0ubdT
	 KjkOkizcZaQ2uhkQuCVYKYJEWhExjlnxxHRLQeH63m2Pk5eCmSEO5hd3zkFxQYMUPiQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798010226;
	bh=fAvR6Z6xDG9UPTCAISlYsZxjPHNpC0QojOjfIN+XZwU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bRPgAGqAlgOiLyc/gMugwjZUvNlsDYKD1F54fCYeCz6hZxpYC9EtKipdjO6HKUal/
	 sS1QLDmX5e+01KTAlmPtcRtAIsaQjbGb5NfMWZqawH5g7pOmshoxhHdkeSO8Y44gld
	 K3M0ucDHKd8sh4LQUu3MA3uHKuvhLx8QR2lIIW63aqbyQ7Xv2XF1S92IDAXUSKl8Qy
	 y/TVmQ91YKxopAFsaIveNtBKw3L0HoGtIuy7vIb8XCcQaMT4ugikFsj5ybNzvIG4OZ
	 gj9QCIcdVe5/acdn9THYDH6DQzvnnwRs3kc0QSQU2GjxkhrwejvVjeG2bZMRpjibDb
	 xqiJd2OvCNnzQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3365540AA6;
	Wed, 23 Dec 2026 07:17:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id EA73C2F5
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 07:17:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DB8C3608D2
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 07:17:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kRsV6HFktzAI for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 07:17:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 949F76063E
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::1;
 helo=am0pr83cu005.outbound.protection.outlook.com;
 envelope-from=frieder.schrempf@kontron.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kontron.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=mysnt.onmicrosoft.com header.i=@mysnt.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector2-mysnt-onmicrosoft-com
 header.b=Vk016U0D
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 949F76063E
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 07:17:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mysnt.onmicrosoft.com; 
 s=selector2-mysnt-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fAvR6Z6xDG9UPTCAISlYsZxjPHNpC0QojOjfIN+XZwU=;
 b=Vk016U0D2oUxuaFzyROt/XLNKE/skMp8Va57NpFoY4361HdI9q+WIaRsDPgsuxDeiU5ljk31jKGi1pgQXKQRE2zAJ2nrE8hoUt/W87FTBmuHuATf4IzFqXrmKcA8TB3h1quJBjBRmOojqPticPcyp5IeBSeAU4tRMxCBh0Ct29M=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=kontron.com;
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:1fb::23)
 by AMBPR10MB9239.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P;
 Wed, 23 Dec 2026 07:16:54 +0000
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22]) by AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22%3]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 07:16:54 +0000
Message-ID: <94313416-4a1e-4f25-ab71-c5da4452372a@kontron.com>
Date: Wed, 23 Dec 2026 08:16:53 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH] boot: fdt: Add firmware ID and version to /chosen
To: Heinrich Schuchardt <xypron.glpk@gmx.de>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Alexey Charkov <alchark@flipper.net>, Johan Jonker <jbx6244@gmail.com>,
 Peter Robinson <pbrobinson@gmail.com>, Frieder Schrempf <frieder@fris.de>,
 u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>
References: <20261222130642.363748-1-frieder@fris.de>
 <3D873483-B0D9-4748-92DF-6E82F2E1DB17@gmx.de>
 <e8d61a1e-0725-43e4-8c67-901c66acc7bc@kontron.com>
 <C5677A14-8137-462B-B947-450D2F8772DB@gmx.de>
 <4dc369ef-8c4b-4c3b-a064-fddbedee70cc@kontron.com>
 <3A8EE929-FC3D-4108-86F3-DCDFF2251FFD@gmx.de>
Content-Language: en-US, de-DE
From: Frieder Schrempf <frieder.schrempf@kontron.com>
In-Reply-To: <3A8EE929-FC3D-4108-86F3-DCDFF2251FFD@gmx.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0436.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c6::8) To AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:1fb::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR10MB4277:EE_|AMBPR10MB9239:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5dd00cde-d8ab-417b-8bff-8619b6aa7611
request-id: fcd53af6-b8cc-4d1d-a3fb-08df60c4b91e
X-MS-Office365-Filtering-Correlation-Id: fcd53af6-b8cc-4d1d-a3fb-08df60c4b91e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|4143699003|11063799006|56012099006|5023799004|261009223027099003|3023799007|18002099003|22082099003|260925021911599003|260925021311599003|260925022911599003|261022105027099003|261022075727099003|261026140227099003|261028144727099003|261021121427099003|261102123227099003|261022115727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: HiQWGndzyTDkTNSxGJoXziMhlJ3GiXAYvuOtpAodR4G3BGtMswIxzCcIIaP6wSS+Wm6yYLz1zSLKsLIvKmEBma1k7qKDzLyCZ5H0QXKB3WbfbChy78a9DonOAYXDzdltj2JtY9YQydRUH1oEzRiMHo1zRFTab/v/MzqkRsCKgXnSjCp4J8LXRj7/cnkzq+XJRk/h4WHPpN19Mi8nRHqECT3byJAqnDVh+K6CHHZbEFib8OM4a5TLkzaNxWIXT6ff5v+mmoOKHoj4RUpDNrWFR607h/H7EzZBv5AC9cQ/TbH1rW8cA9XT5pHeTCNE/4b2dvVQTU2z+6kGtJslcFrzD1+Z/Kj/Sx5V/r6/SETsVVwVCPHtx1pqF4m3NYz1wZPlxeie4WgpGyxDdth9iFqwa5/bae3bv5lbZLbn9PWP128jmDLZGx2u8eoUg16jxf4RjtIggg+kVQBQdszLz45jPUf5p97uf7mv2f+nJDIq0phj0l1xLZcIJ6x2QjhGXU/Bdnl1z/ByG8HErNKAJyYxXN+FugPW31h+iCIzCnprXgaISJZQZsJ2hCsqthIvuZTVjpWoqUacWE4WoFt9zmN7+Icy05Tw2GX97dAAerDMQaPXGwd8A+2qOiA6+MElL2QS
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(4143699003)(11063799006)(56012099006)(5023799004)(261009223027099003)(3023799007)(18002099003)(22082099003)(260925021911599003)(260925021311599003)(260925022911599003)(261022105027099003)(261022075727099003)(261026140227099003)(261028144727099003)(261021121427099003)(261102123227099003)(261022115727099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?c2ZEMWJXR0FtcXFuT0UxVFdJcmZ0VnZ6YnFvZDJiZnVqUGQ2amlkYWQ1bWpR?=
 =?utf-8?B?Ni83WXcwWnVVTFNCSXlPT1BEOGVrVUM4SDJNMWVtSFNSYk1qcGhhZkltVUk0?=
 =?utf-8?B?ZmpJUUw4VU00c2RZV3JCaDRkc1YwOHJxUElhZFdkWklLbnF5WWV0cENoWHpV?=
 =?utf-8?B?dFNaWkR4QXFNQzMxME42eTJ1TTB2ZFhFZkV0cjFHQ1dsUmdOeEovcmMzSmg3?=
 =?utf-8?B?TUpFTC9JK2Q1aGluYmNzZ0hUZEZPUlRRNkxGb1d5VjZEdEVKSVNlZzc4ejRL?=
 =?utf-8?B?MXdqVUFFb2FEZnJYeGkvYy81L042dTNUZG83WTdGWGlGK2xSTDZ4eUNkTmZj?=
 =?utf-8?B?dkt5aUF5QUVGMVgybUdrMzQrelRNRk1rQTM2SHlCTFYwTXZIQ3Y3QmR2ekJF?=
 =?utf-8?B?QmJlaStabEZQYWNJVEhqMTQ2ZkdjUWJ5WUg0cmR3elhnMUo3UllnYUZLY0hK?=
 =?utf-8?B?eEc0R0J6eU5LaDZJL05jdkV4ZDM2em01amt3dmNtY0s1K0ZvQ1JEMVFMZkZ0?=
 =?utf-8?B?REQxaWhMREcxZlhZS0RrQVp4Tnl6RFQrd0p1T0QxUlIvOUFFd3lYN25mbzNw?=
 =?utf-8?B?Yld6VXYvWUhwMUhyaDBweHQxN0t5TythbHY1N05ZVlVQemU4bXFTU1ZTTVVE?=
 =?utf-8?B?Z2NLOXNycmhDODJiWk92OGVlSlA0MkVQSGtiWEpGUjdTMG1ldjJLbkhPVzlx?=
 =?utf-8?B?cmY5NFhzeVMvVVFxZFoyaVNldlZtcTQrSDhiV1FCQ0QrRngzdnJaVkpnSWZX?=
 =?utf-8?B?d2o3eHBVRktnMWFTdmdESnhhOUFRam5jUHlBYXNrQVVndFprWkY5K2dFMzVP?=
 =?utf-8?B?eXhlNHcvdmg3djNNZWlLTnZ3Qm91TFFEbmVDRFJCR2UvTk1neGVnTHBYaWNz?=
 =?utf-8?B?Z21BaTVqQ0k3M3lqTk16VlRqcEQ1amlmY05FL3dudVcrYTFIRVZwN0JaYWJI?=
 =?utf-8?B?VDJkblVVcjlKQldRcWZWOURHR1hRUmpCdUxhNDV3SnZpeEY2UGlSVzl4RmMv?=
 =?utf-8?B?YlFFT09tTVN2RUczdWhMdHk4eHZVandXMi9QbVhzbzhUZ3BYYkZja1dEVHFH?=
 =?utf-8?B?QlZ4UjZieHU5UXFSQmZqRE0zbTFNOTZaUEg2R0daam0yakJZOU02RWg0UE1o?=
 =?utf-8?B?aEs0STI1SUN3MkxIeVJ5VVN6OFpLQ2Z4NitYdEFKSEM1OHdFNXVSNU5WckVn?=
 =?utf-8?B?WVM3Vldyc0J1QjRZSlE2b1lkU01pQWtQM3JjeGFyZ2NyWFlMdlc5ajRjK2FY?=
 =?utf-8?B?U1Arb0VHUzdoYzN1QnZ0TkE0NHVYdlVaVnZsZ1A0TGJncXVxZDYydTVaS1lV?=
 =?utf-8?B?cjNreWRwOEJkRk5hM1BHWk9jeHJJREZjNXFiWm9jY3FRU3hLaUx5VW5LTEtw?=
 =?utf-8?B?eEUrMHM3NEExZHdoSXUva29uNUtPbnpIK1ZWUGNUNk9aQllQenBXMksxOXNK?=
 =?utf-8?B?djkvZE1SbFltMHBldU56OVRMbndiZE9oSHBvZXNaM2I0WDBYSVJjRkNJWWpV?=
 =?utf-8?B?SWI4ekpURFhJTDlyNWNVMFc4L0FIRlJxTW1EZ3Vla090eHE5dXBOZnk4bkI3?=
 =?utf-8?B?R1RnOFZiZEo5ZmVhcmRvaDhPR1dXSWx4bGJ0dlVEL2t4RzNFc1hvczJRTFhY?=
 =?utf-8?B?b0hmcG5sdnhLWnJYRnBkRUN6R09mSjUwOTJvbWFJWURpeDU0MnYyZVYzM0Nz?=
 =?utf-8?B?cDdmb1YxS1F0YkN5S1FjMThsbW5NSGt1MjlzaUU1RHVqYjdjZWxHTUYzWmJE?=
 =?utf-8?B?TVRzSUVhOHFFT1lnNmc4eFNLS0xEM093dytVemZTZ2Q5T3czcG15Y2RlOGd6?=
 =?utf-8?B?MElSbFJ6OVNsa05pdDJ4Sklsei9FbHhNd3NuZXd0VytSTWpNM0R0YjBNVmVz?=
 =?utf-8?B?NHg3UHR6UXZkRVp1WVpabFk4WHJwOERRY0N5WURTSSt2RWJaTkxzU0dQbVJ0?=
 =?utf-8?B?bURIcDhINXZKd1hpcDk1WnBSUG9ZWm9JMW9BeTFHdUN2cVFrT1VnQTV2bTg2?=
 =?utf-8?B?cFdxSERTN28xNlNPWDcvbnhDMC9YdldRNFNNV0hQSEMvd0NLUUU5M1dpNmFo?=
 =?utf-8?B?RlJsdWdXZlBJWDJ6REhQZFlUdlFvMnlnVU92Z2dlRGJoaENiMmcyT1lMK1Yr?=
 =?utf-8?B?amdtNDM0OVZCTTBmbWs3dU5Ya0E5bm1IbTJIZzQ4endaUHlyQ3dxYVdZVy9w?=
 =?utf-8?B?N0U5TS9qeEQrUFRWY0dsTjJEM01aUFlialBBLzVFK1psTUJQSXNadEdzaFU1?=
 =?utf-8?B?MmFvdE9tZTBVcS9LcWluY3ZSMEtTV2hLSnJLRi9HOWgrektyRTJ5UjE3ZlhK?=
 =?utf-8?B?dVJSaEswOXBhYitGT05wWTFBMkNtMG9YaTNMQW9NcVBrcXZXT0VZbFlMTTJ4?=
 =?utf-8?Q?KpBYjiX2j9+VIDgM=3D?=
X-OriginatorOrg: kontron.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fcd53af6-b8cc-4d1d-a3fb-08df60c4b91e
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 07:16:54.7556 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8c9d3c97-3fd9-41c8-a2b1-646f3942daf1
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fT5j69gWXObzuWuqnvWZMgFzSJb3ngKkB9XSGmzUobecL0xlTkSntQi0qRUOmfiLqyrtniu3b3BC4kJXmp9DyOHv1gy7Df8QXzJb7GeKJ4c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR10MB9239
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 22.12.26 23:11, Heinrich Schuchardt wrote:
> Am 22. Dezember 2026 21:32:55 MEZ schrieb Frieder Schrempf <frieder.schrempf@kontron.com>:
>> On 22.12.26 21:00, Heinrich Schuchardt wrote:
>>> Am 22. Dezember 2026 20:17:07 MEZ schrieb Frieder Schrempf <frieder.schrempf@kontron.com>:
>>>> On 22.12.26 19:33, Heinrich Schuchardt wrote:
>>>>> Am 22. Dezember 2026 14:06:40 MEZ schrieb Frieder Schrempf <frieder@fris.de>:
>>>>>> From: Frieder Schrempf <frieder.schrempf@kontron.com>
>>>>>>
>>>>>> The /chosen node tells the OS the U-Boot version (u-boot,version), but
>>>>>> not which firmware release U-Boot is part of. A firmware image also
>>>>>> contains components that are built separately from U-Boot, such as TF-A,
>>>>>> DDR training and trusted firmware, and a new release of any of them
>>>>>> leaves u-boot,version as it is. The OS has no other way to read their
>>>>>> versions.
>>>>>>
>>>>>> An update system needs to know whether the running firmware is the one
>>>>>> an update was built for, and whether it is new enough.
>>>>>>
>>>>>> Add the options FDT_CHOSEN_FIRMWARE_ID and FDT_CHOSEN_FIRMWARE_VERSION.
>>>>>> If set, U-Boot adds them as u-boot,firmware-id and
>>>>>> u-boot,firmware-version to /chosen. Both are empty by default, so that
>>>>>> builds which are not part of a firmware release do not claim one.
>>>>>>
>>>>>> Tested with the sandbox fdt_test_chosen, with both options set and with
>>>>>> both empty.
>>>>>
>>>>> If you are using UEFI, the different updatable software parts should be described in the ESRT table.
>>>>>
>>>>> Could you, please, elaborate on your use case.
>>>>>
>>>>
>>>> Thanks! I already wrote a few lines on the use-case below. I'm not using
>>>> UEFI.
>>>>
>>>>>
>>>>>>
>>>>>> Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.com>
>>>>>> Cc: Tom Rini <trini@konsulko.com>
>>>>>> Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>
>>>>>> Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>
>>>>>> ---
>>>>>> Use case: an A/B update system (RAUC) checks before installing a bundle
>>>>>> that the running firmware is the release the bundle was built for (same
>>>>>> ID) and new enough (SemVer precedence). Firmware built outside a release
>>>>>> sets neither option and is reported as unreleased.
>>>>>>
>>>>>> Some related existing interfaces which do not fit:
>>>>>>
>>>>>>  - u-boot,version / CONFIG_LOCALVERSION: describes U-Boot only and does
>>>>>>    not change with the other components of the image.
>>>>>>  - The firmware-version node (doc/device-tree-bindings/firmware/
>>>>>>    firmware-version.txt): holds the lowest supported version of
>>>>>>    incoming EFI capsules per image GUID, not the version that is
>>>>>>    running. Our boards boot Linux with booti through bootstd and get
>>>>>>    their firmware by other means (factory, uuu, RAUC).
>>>>>>  - SMBIOS: no kernel reads the SMBIOS tables from the DT.
>>>
>>> There is no SMBIOS information in a device-tree. The sentence above is unclear.
>>
>> Sorry, what I meant was that there is smbios3-entrypoint being added to
>> the chosen node in U-Boot [1] but nothing on the kernel side that would
>> handle this.
>>
>>>
>>>>
>>>> See here ^^^
>>>
>>> SMBIOS and device-tree are both provided by U-Boot.
>>>
>>> SMBIOS table type 45 (Firmware Inventory Information) is where you should describe versions of different firmware parts (like TF-A). The U-Boot version is already available in table type 0.
>>>
>>> SMBIOS is one of the information sources for fwupdmgr.
>>
>> Ok, I see. It seems like the table type 45 would fit our needs. I also
>> found the kernel side now [2]. I just need to find out why it wasn't
>> merged back then and how to get it unstuck.
> 
> Rob Herring (maintainer of the devicetree spec) suggested to define a property for passing the address of the SMBIOS3 entry-point here (without "linux," prefix):
> 
> https://github.com/devicetree-org/dt-schema/blob/main/dtschema/schemas/chosen.yaml
> 
> Cf. https://lore.kernel.org/all/CAL_Jsq+421HUCRQB5ua9p2UBPi+sq8L0aSYpxVGgJpbpWu2MUQ@mail.gmail.com/
> 
> I guess this is where the work would have to be picked up.
It seems like the binding got merged:

https://github.com/devicetree-org/dt-schema/commit/f8481492006d19af3c2c5b245f1e8b6df1cf195b

But the parsing from
https://lore.kernel.org/all/20251031115917.713105-2-adriana@arista.com/
was never merged. I'll pick that up.
