Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 611D1606A339
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 22:46:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Fn/P7HGj
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3DB6581E78;
	Fri, 11 Dec 2026 22:46:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0z5ANVk_ExDJ; Fri, 11 Dec 2026 22:46:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 78F7681E6D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797029186;
	b=qM1sw0seRi/TPDYlTRQDyIPurviAaPFATQ166iYbv1817jO+NA88Xc/dpZ++RsgzK+cY
	 MH3JMSfK+DA3voV9FwIBttZRWJSvNXeeuNL/knnkw4gJ1CwutpyvMfu+0sL+X8iQ1bA5i
	 NZtLhNHBwkiB7Aficz9tr5eZY2uZeGD6rPHELAJB8ZAA1/HQiMwvJWLTwKd67JlM/gVtv
	 H+rmdcYIQ2eTFMmZwt9i0fJSBlbUkQCcusfKEOJ8dTrDo7fQDKiJjKhgUOn14YqehePMP
	 Uf5MNJHYFEMcEGdOO2wujgvKFJphrO+cuPGPsLOBPH2XXoZt04IdzNBZeK0yqKEZWvw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797029186;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-MC-Rep:
	 Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:Received:Received:From:
	 Date:Subject:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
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
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=36UPfR2bc0eX7hRQJOoef8pLaxlqyzWRsa+NaqNkA00=;
	b=k5RwePkvpm+JEOX/0+6fYEvGqGzITGrjouWwfTvybbZIrbd6hzDnwuyuonw3Lclb/dhc
	 Iqd89fAYfUNq7etpbtWQBpM1q3BgY1g/ZHBM37k+ge2mIfpPiii5QNsiQnRoAChISKgTM
	 S2VCS9DjMWJJMj/vZQ3Z2edfZXYo82HweCO6+lrMKwv7iapCOMermtFQuPWc+8lUHYT6Q
	 wICfHHx6p5vT6SbAWjTpnhU3JgYmWPMPyOWAjVHqSZuen8rF/9S2xt9poIzmfeUa+Kqrk
	 sYb4ezjNdh8G7b0YYg+VoS2AibU7wsussT8Yb0IUIP0m6KykmSic238cqXEK0nT7AdA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=none header.from=data-modul.com;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797029186;
	bh=36UPfR2bc0eX7hRQJOoef8pLaxlqyzWRsa+NaqNkA00=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Fn/P7HGjp7eO6vXgcBG4mJtMmTE8T/E/xG6oRUt5j/zYfV1w7cdRhEhgPD/tUGSkA
	 Fgj+zfyH5GutSD2UTp+WT9iVu6PqQDcgG6jRo0vzFrCb9G/L4Kmk65UXIJQbgxTecz
	 RzPNS1fSZ7C954wkfCKLGPTZqqCVz058Pfs1ZORDaDIfsPsBVdM1Q5q57PJRzBrxCi
	 hAm4y+S1cpnVoH5GkG+rWKJ2jIc5a24VI4BtOclbrsViUIUlI09RPeAektNurmod+E
	 8pfE3QArXZxlylZg8TBTPIIuR79TBk1gy1RfNHouocLYAUbgsQDxrOWkfCRRjmnpxs
	 ipsGM3w7lXmdw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 78F7681E6D;
	Fri, 11 Dec 2026 22:46:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 17566364
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 22:46:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F1B5D81E89
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 22:46:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TL4zU32LtfQj for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 22:46:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CBA2A81E5F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=194.104.109.119
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=194.104.109.119;
 helo=de-smtp-delivery-119.mimecast.com;
 envelope-from=bstruempfel@data-modul.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=none (p=none dis=none)
 header.from=data-modul.com
Received: from de-smtp-delivery-119.mimecast.com
 (de-smtp-delivery-119.mimecast.com [194.104.109.119])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CBA2A81E5F
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 22:46:23 +0000 (UTC)
X-MC-Rep: binary re single
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazon11020138.outbound.protection.outlook.com
 [52.101.84.138]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 de-mta-9-LYXhDOPNOs-wW9QFxrb9aQ-2; Fri, 11 Dec 2026 22:46:20 +0000
X-MC-Unique: LYXhDOPNOs-wW9QFxrb9aQ-2
X-Mimecast-MFC-AGG-ID: LYXhDOPNOs-wW9QFxrb9aQ_1797029179
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24) by AM7PPF1A22DFD09.eurprd01.prod.exchangelabs.com
 with HTTP via P2P; Fri, 11 Dec 2026 22:46:14 +0000
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 ([fe80::561d:c9c2:9299:e2fe]) by
 AMBPR01MB12905.eurprd01.prod.exchangelabs.com ([fe80::561d:c9c2:9299:e2fe%5])
 with mapi id 15.21.0688.009; Fri, 11 Dec 2026 22:46:14 +0000
From: Boerge Struempfel <bstruempfel@data-modul.com>
Date: Fri, 11 Dec 2026 23:45:51 +0100
Subject: [PATCH v2 3/3] usb: ci_udc: take a dequeued request away from the
 controller
Message-Id: <20261211-bst-main-ci-udc-dequeue-flush-v2-3-c75ce51f8abc@data-modul.com>
References: <20261211-bst-main-ci-udc-dequeue-flush-v2-0-c75ce51f8abc@data-modul.com>
In-Reply-To: <20261211-bst-main-ci-udc-dequeue-flush-v2-0-c75ce51f8abc@data-modul.com>
To: Peng Fan <peng.fan@nxp.com>, u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>, 
 Ye Li <ye.li@nxp.com>, Boerge Struempfel <bstruempfel@data-modul.com>, 
 Boerge Struempfel <boerge.struempfel@gmail.com>, 
 Xu Yang <xu.yang_2@nxp.com>, Jason He <jason.he_1@nxp.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: FR4P281CA0138.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b8::12) To AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMBPR01MB12905:EE_|AM7PPF1A22DFD09:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4c6d4f22-99d6-48c0-8cd6-1087a1059f5c
request-id: 6da9cf5b-a1e8-41dc-3a63-08df57d88f73
X-MS-Office365-Filtering-Correlation-Id: 6da9cf5b-a1e8-41dc-3a63-08df57d88f73
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|7416014|376014|1800799024|366016|23010399003|56012099006|55112099003|18002099003|22082099003|261028144727099003|261102123227099003|261021121427099003|261021123027099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|10067099003
X-Microsoft-Antispam-Message-Info: em3OprMf3Zbiil944JTQcERjS5Bp/ES3ny0g8JWM3KMkxhJZtccDmLQTS6A+4E+8KfUVuedCu0UGzlpf2+6ghBf7F9g2Zqwt2fA0WKPjTUQbR/zSP8HCW3E75iYmoAECkj4vLVBnooij1T55TDqTksxoq6Aszz4mUYr6uyOykrrPftG8IueV3gkkvtVVWGITHKPqchiQyPFLgj2PqmWBlVRli410/oeaJK98s01Ci3t0uLuNGLqkvkrrKJRXjpji/bpBUhmlFOkQ90mD9CopWZkiiqet/z1SImNW+6lry3IGB2/8nmy2LesHUaVnTVYLjqAcpZiXs8iPzdlxCOKxQxTMTpgWljazd10ay+mQY+tVPop4i7dumwX0ME6PKJsIPNT61KojIZtrR/zAXZyyIgVg/uv/1aIMIag0z8uK4O9oSF6OhE01puL2L6o+pBAsmOqt46YrrVRp4WRvF/wqn8FSmiXMulAyN3vRXVa4oYNwNq0YVVQ2mwSE5N5Vq0M2lBv9FoVBaVZ6O3OxrXNjDqQITY8iU2Z0qm7A+iUxuDiGQsC0FIT24hYv2vzJhvYRV5Gx79+w1FAqeqhIOGEB9L8x3nocgY+qq0z0sz1d5vkItMFjhhpGYmsshKzDfxzQxjENuHqKNZJLa08DZUVfv+/d+3QZn4LF0b72tK/Focc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(7416014)(376014)(1800799024)(366016)(23010399003)(56012099006)(55112099003)(18002099003)(22082099003)(261028144727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1102
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?LytqN2U5Mkx2MWlPM3pUQTlTeUdncy9VdkpuNUN6VFpZOEVZTkpxVTd1ekRF?=
 =?utf-8?B?OGlSY2lYQTlSbnNyMHdFMHBYbHhwdERtemlsdmZtZHhDYjBSNE9YdUxGL2Fw?=
 =?utf-8?B?UmFCV2p2enplQk5WZmNzVjI5MFZGTjRYOHZSTlhwb0RhaDE0aU4zVzMzTGRW?=
 =?utf-8?B?WVhoWlB6eWpFc2k4ZTluaXppSWRIbkdBTEhQSW9sNDFLSmRqQTM1d3R2ZDNw?=
 =?utf-8?B?L3YxckJHTWxtUVBZN3YwM2k1YzUrUG1peW5iVUthdE96bjkwTzdURnh2SWtj?=
 =?utf-8?B?bHN0WUo0S1VYbXlNblNmSkpGY2lIOVIxeWdhSFhZaWFPV0grWEh4SWFRa3Za?=
 =?utf-8?B?TWRyVm1QNm9DY3dRcHJBMFMxQmNGK2pJZlRWYnJaRUlQaEhFS0diME8xRjdo?=
 =?utf-8?B?dDhsK00zNjFLT0tNSU5EWGJwK01HR0R6MUkzR2RJZytFTkxWU0xwdFkwQmsr?=
 =?utf-8?B?OUwrUDFrdzhJd1hOeG5SQ2pSVHpLaGVvejZOZWdkU2V4WlM4SnYzZ0xlOWhC?=
 =?utf-8?B?V0ZHazNpRkNaWW4xRFhBV3BFV3E4NEFrV29WR2pSaXg5QkNZcFdFaEZ6MnJL?=
 =?utf-8?B?SUdJbTBNNGgvRFlMVHpGVjlkYnN4aTJhQ2dSU0hlSkN2N3dUWkl3U3pxc0Yw?=
 =?utf-8?B?R3Bvc1crUm56SCs5V2dZc2FnWEtha3VMSUtkamdxM0lUOUxycUppRmYvQXJi?=
 =?utf-8?B?NEx0MFdpMnhnbXk3Uk1hb0JQM01sbXFKM1FzaDNtUkNvOTlkRHQwZlVjMnBk?=
 =?utf-8?B?SjRaNlpLTG9tS1NjT1JSUk5SNnNxT01FcDFnb1FJVHFoVWdkenFSa0FEVWtP?=
 =?utf-8?B?cGYwcTFRTSsyT2Y1akhSdmlNYk1zY0UyOGRxOVRZUHVrRC95U3duOWt2K290?=
 =?utf-8?B?cVhrQzdRSjlNaStYV0NVdGQ2MWo2TVN6dXFVNHpFdXNKTzVkaEp4enNYRjhh?=
 =?utf-8?B?YitrNEZNblB6U1BLMmlWRmRuWHZnRWRZQk1KYm9ZbUtNY0dhZFVEVEEraFMr?=
 =?utf-8?B?SGdsUHFjb0kwamF1NlJIdjAzSjZ4Ymcyd1lheHI2SWdXbzEwOWxiRDdjeWJt?=
 =?utf-8?B?dzhLUlpwbEFjbDUvbCtabkdJRGxpTE5EVm9rWHE3UXovd1d4bk82czdJcldo?=
 =?utf-8?B?bmZGZTc1TGFxUUZkbUxLTFhNN0Ryb3ZldWYxUFJnRlZsRjRibFV1VU4wRU00?=
 =?utf-8?B?bHI0VWRJd3N4MlhIenZYUWtYdVp1Ym1hWWxDL2JoODdkOTVNUEdacndCK3h6?=
 =?utf-8?B?R0JRaDZQWmh3dHhubG5QRWNsTUx6aVY5eWFGVEpleTliZVlYaXcvTnlUUldW?=
 =?utf-8?B?LzBCcWE5SlBKb3JOdVNCQXdHc29EVkdLWDdmUzBsMkMxbkVoQzJJSmZpeUs4?=
 =?utf-8?B?S3FDTnlBRXpXRzREazhHdHNYZDFiM0gwWndHUGNzTHZ6VjhlRnkrQTZ4bEwr?=
 =?utf-8?B?U05VOG1hNGQyeWs2dStMZ2Q4eG10VjZoTWV3cjFkQUxZOWdVQzF4UGYzTVVL?=
 =?utf-8?B?Mm9VMnl5WVpQQlJWaUcrWm1XdFdqWi9wQnVQSWMvSHBrSSs0S2IvdUdiOSts?=
 =?utf-8?B?T011U1dxQzNzeDUyRnBUQXg4RCt3VTBCRitEeHBuYVV0WFMzaEE2NHBrN2ha?=
 =?utf-8?B?UDh6R3o3ODc4Q2lVTUxYNDYrMUdvamJla0t6cFBqRmNxQ1VaRElOQ0ZNbm81?=
 =?utf-8?B?STBXV3hFTC9nKzRNc2dQSW1zZFp4R0pUQ01LT1MwOUZjWHM2QWg1eVEzSlJJ?=
 =?utf-8?B?Q2I0WVNXLzB4T0ZtVm40WlAwY0UybitXZVRPVDNUT3RzN1pWbFU1eFVkTEwx?=
 =?utf-8?B?S3BHcHlFbzF6VGFvWFZPa3JkS3hDM1IyRzExc0F5U01TRmJZVzFEY2NiQ0d4?=
 =?utf-8?B?bngxU2Uxa2taTUxTQXpsYXlQRlhBM0c1ZkU1SmhEQVVocGF3OUdTb050RndC?=
 =?utf-8?B?bjF5NUFFbzhXZVFuQ21ZdDJuOWxuMzZ5bi9BL29ndGVZZHR3d1A5SDVjWU45?=
 =?utf-8?B?bDhlNnVBNmRSODhUNERVamtjOGpDWnVWM2ZiTkZJUFBNaWpQNmdYa2toZEVq?=
 =?utf-8?B?Q0pvV3hMUUZOOWRhU284bUd3bVdodXBZcmYvVGJhZlJDbVMwYWVncEE3NGlV?=
 =?utf-8?B?RWV6YWdGM0hhY2Q4VC9vWTdZek9HVzNWMnYyVW5Cd0tROC9ONnR3eStBUGlW?=
 =?utf-8?B?WjdBdVUxdnNLQ1hlQmpTVzltRC9zTUYzS1N2VFBQZWZ0b1RTNWlzOXhyK3g4?=
 =?utf-8?B?VzhwTXNORXhrQmpnQkxpS3ovS1ppbmk1ZFptWm9hRExjc2ZjVERWOStmMjlE?=
 =?utf-8?B?a0pFdkdzcEJuckFaWHRPYjg4aDZka2dvNDNKNHVjTWpSS3lMV0swazJYTExU?=
 =?utf-8?Q?P4xXo5r4l74a/Qe5fnQqlf54GRlVlRBsWhLbS/ZuGcsOP?=
X-MS-Exchange-AntiSpam-MessageData-1: 9f1GmXNgiS1w4mz00qepr9Tiqw9QasbWA0w=
X-Exchange-RoutingPolicyChecked: CMR1/53u0QE4a4BLgYVNGEZXSV8mIBbjl45DX2kxAIIlX0ceGdY7i8pRk6bFKznLVP6AVuLaHEvPUwky/tgHpTc81NwlzII82/BrXHjEnUF8uRUKAEBvIE7Mu4O156YqP+7aB5CZJOpLlxckXxuKgmhFGZPDqhg5eZP8otT4n0SoDfdMeFOKPrj8CSO/Z1PPTKQ2QLSUmxYK7VRQp4k00ek4vCSCoGNZJxxaTRCN7bjWU7rhuRJuAbWWfF69gHJFRJfxP771GpD8w/rb3vcsp9UEp0n0MeEx/V0NOrDfFj8vdbO9xu1ffPfgQtvuxpYyI+HIYIjSCBlK05dxe/571A==
X-OriginatorOrg: data-modul.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6da9cf5b-a1e8-41dc-3a63-08df57d88f73
X-MS-Exchange-CrossTenant-AuthSource: AMBPR01MB12905.eurprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 22:46:14.1635 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d72fb47f-f4be-4915-91c7-ebd53299157b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wS8xDN17c4kvxQDp5+AhA6cVcJJWMSktR97zCNr+jssOnNfeASA5KubYZcgL2Jc+waxH6LSgi7gyukBFit3grPH/QdgREwb6m/8l27jcdAo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PPF1A22DFD09
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: a2f8ExSn8J8SD-5B1XF2lOX1GuqdeOukMlwcm-6GJZk_1797029179
X-Mimecast-Originator: data-modul.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ci_ep_dequeue() only removes the request from the software queue. If
it is the request the controller works on, its transfer stays primed,
and depending on whether and when the completion arrives:
- a completion can arrive after the request left the queue, and is
  then reported for the next request of the queue, whose buffer never
  received the data,
- the remaining requests of the endpoint are never submitted, because
  req_primed stays set,
- the extra dtds of a request larger than 16 KiB are never freed.

Flush the endpoint when the dequeued request is the primed one, clear
its completion bit, free its extra dtds like handle_ep_complete() does,
and submit the next request of the queue. A flush that times out is
reported and the dequeue goes on, as the request has to leave the
queue either way.

Fixes: 70eaeb03c1fc ("usb: gadget: ci_udc: implement usb_ep_ops dequeue cal=
lback")
Signed-off-by: Boerge Struempfel <bstruempfel@data-modul.com>
---
 drivers/usb/gadget/ci_udc.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/drivers/usb/gadget/ci_udc.c b/drivers/usb/gadget/ci_udc.c
index fc3e789b758..8cce167af7a 100644
--- a/drivers/usb/gadget/ci_udc.c
+++ b/drivers/usb/gadget/ci_udc.c
@@ -626,7 +626,11 @@ static void ci_ep_submit_next_request(struct ci_ep *ci=
_ep)
 static int ci_ep_dequeue(struct usb_ep *_ep, struct usb_request *_req)
 {
 =09struct ci_ep *ci_ep =3D container_of(_ep, struct ci_ep, ep);
+=09struct ci_udc *udc =3D (struct ci_udc *)controller.ctrl->hcor;
+=09struct ept_queue_item *item, *next_td;
 =09struct ci_req *ci_req;
+=09bool primed;
+=09int num, in, j, err;
=20
 =09list_for_each_entry(ci_req, &ci_ep->queue, queue) {
 =09=09if (&ci_req->req =3D=3D _req)
@@ -638,8 +642,34 @@ static int ci_ep_dequeue(struct usb_ep *_ep, struct us=
b_request *_req)
 =09=09return -EINVAL;
 =09}
=20
+=09primed =3D ci_ep->req_primed &&
+=09=09 ci_req =3D=3D list_first_entry(&ci_ep->queue, struct ci_req, queue)=
;
+=09if (primed) {
+=09=09num =3D ci_ep->desc->bEndpointAddress & USB_ENDPOINT_NUMBER_MASK;
+=09=09in =3D (ci_ep->desc->bEndpointAddress & USB_DIR_IN) !=3D 0;
+=09=09err =3D ep_flush(num, in);
+=09=09if (err)
+=09=09=09printf("EP%d/%s flush failed (%d)\n",
+=09=09=09       num, in ? "in" : "out", err);
+=09=09writel(in ? EPT_TX(num) : EPT_RX(num), &udc->epcomp);
+=09=09ci_ep->req_primed =3D false;
+
+=09=09/* The first dtd is the endpoint's own: free only the chained ones *=
/
+=09=09item =3D ci_get_qtd(num, in);
+=09=09next_td =3D (struct ept_queue_item *)(unsigned long)item->next;
+=09=09for (j =3D 1; j < ci_req->dtd_count; j++) {
+=09=09=09item =3D next_td;
+=09=09=09next_td =3D (struct ept_queue_item *)(unsigned long)
+=09=09=09=09item->next;
+=09=09=09free(item);
+=09=09}
+=09}
+
 =09list_del_init(&ci_req->queue);
=20
+=09if (primed && !list_empty(&ci_ep->queue))
+=09=09ci_ep_submit_next_request(ci_ep);
+
 =09if (ci_req->req.status =3D=3D -EINPROGRESS) {
 =09=09ci_req->req.status =3D -ECONNRESET;
 =09=09if (ci_req->req.complete)

--=20
2.56.1


