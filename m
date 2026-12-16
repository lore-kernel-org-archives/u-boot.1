Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D07D606A68C
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 21:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YpssjYfa
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2528F60E9C;
	Wed, 16 Dec 2026 21:43:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uhJxT2tM-2Aa; Wed, 16 Dec 2026 21:43:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5BAB860BBE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797457387;
	b=E5tzkNI9vTx/WQex/3XYm2CE0iDekwnfWYINjKHGzSnw5weO7P1gdFMzUh0sF8MhdyyM
	 x7I0CaGkyGpSEzj33jGC0q3zLtVxDJUZoSRxJlaeu6LafM3obZSMhdxwVKKzRw0TZbf+Q
	 OQR2KmIZoYh1mSQHpfMCwpTTw+9GuhAcUt5WgM4wJnEn+UWHGnp7gUHG0gKDCZR7lW8AV
	 eRUNK58viQUOZfsSKaF15zy6kXPCvR59Hg836IyezyffF3OtcoPKYGti/yB4GkA+Wku0q
	 UEW1h4imcEuUkcLFA1STe4lTvEO4zR13oAesicZ9UdZJYDfJ1oPiZ9jcfKV+DkCM8wA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797457387;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-MC-Unique:X-Mimecast-MFC-AGG-ID:Received:Received:From:Date:Subject:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:
	 MIME-Version:X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-AtpMessageProperties:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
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
	bh=7jGIFFNhsQboIfqQVTQshT8UOR3DzB9esxtGqFyeHFE=;
	b=li0c00YLCwqKYzsc6C/jxurEbvPiGlBhXE9YZgLySbF5rThA00JxluiM6eTDVgfPgsk0
	 z8XtwKtzn/hhPJ0vOaWgkMiHiYuWFxl2nyLnZtViFZ+XSKuFjOQo6J+MTvqMLdVfbv3iz
	 y7J6TNXbVSUUJIf/HftUFQHYC810gNahNVbWOve1wZ28C2FROk+Ld69yAvzoqkNqL5Bvr
	 qqLul4tKxZlVi9LmHjGi41ceFGkbRAWl19rAllCs1DZh7q3P/1aryp30QBsUW0aW1f8t0
	 NhbtUjquExp+qfF7E4UNzeX3Zyyx5xCRNxg32QmFglT3xWzBUYkiViFpoLzusNtRtaw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797457387;
	bh=7jGIFFNhsQboIfqQVTQshT8UOR3DzB9esxtGqFyeHFE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YpssjYfadL6RcFVu9hzfxvWpzamw2c5ePV+V7KyOWd5mk9ws/TD1tkZyalWn6hhwt
	 EmWhGQuLPGQL+gg9ZNrWQW1MEniwtAVCYm96H1d+FT99nDGxCLGUEtPnmgeSpPxGL0
	 JCfa9LC+1VBE9+gMIZOVS28x2s+NW9pwhadEStv322Yqg8+8JGVrvoudw3foxO1amP
	 9o85eQw2YOjccKox+9oWFJ6N0LS5Ij7AWlgrnocg2NsaPosQdqkL4NrKxDNa/3J+Dq
	 0j9kA0rtz2EN3zhQ1km5waZF7xX0aftU2CpdMlUU21dlh0nGNKUL2oqnOo2CiZu9p7
	 Xpgir2fdI/XoA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5BAB860BBE;
	Wed, 16 Dec 2026 21:43:07 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 25C29F3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 21:43:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 178234068F
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 21:43:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RYRDFzwHEtdW for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 21:43:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org EC7BB4042B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=194.104.109.119
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=194.104.109.119;
 helo=de-smtp-delivery-119.mimecast.com;
 envelope-from=bstruempfel@data-modul.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=none (p=none dis=none)
 header.from=data-modul.com
Received: from de-smtp-delivery-119.mimecast.com
 (de-smtp-delivery-119.mimecast.com [194.104.109.119])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EC7BB4042B
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 21:43:04 +0000 (UTC)
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazon11021128.outbound.protection.outlook.com
 [40.107.130.128]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 de-mta-13-B2E8FDDDMhm_d7XCNfFH1g-2; Wed, 16 Dec 2026 21:43:02 +0000
X-MC-Unique: B2E8FDDDMhm_d7XCNfFH1g-2
X-Mimecast-MFC-AGG-ID: B2E8FDDDMhm_d7XCNfFH1g_1797457381
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24) by PAXPR01MB8552.eurprd01.prod.exchangelabs.com with
 HTTP via P2P; Wed, 16 Dec 2026 21:42:58 +0000
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 ([fe80::561d:c9c2:9299:e2fe]) by
 AMBPR01MB12905.eurprd01.prod.exchangelabs.com ([fe80::561d:c9c2:9299:e2fe%5])
 with mapi id 15.21.0688.009; Wed, 16 Dec 2026 21:42:58 +0000
From: Boerge Struempfel <bstruempfel@data-modul.com>
Date: Wed, 16 Dec 2026 22:41:48 +0100
Subject: [PATCH 3/4] crypto: fsl: select SPL_CRYPTO for the CAAM RNG in SPL
Message-Id: <20261216-bst-main-spl-crypto-for-sha-hw-accel-v1-3-7e05b30f6bc4@data-modul.com>
References: <20261216-bst-main-spl-crypto-for-sha-hw-accel-v1-0-7e05b30f6bc4@data-modul.com>
In-Reply-To: <20261216-bst-main-spl-crypto-for-sha-hw-accel-v1-0-7e05b30f6bc4@data-modul.com>
To: Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Stefano Babic <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>, 
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, 
 Gaurav Jain <gaurav.jain@nxp.com>, Marek Vasut <marex@nabladev.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 =?utf-8?q?B=C3=B6rge_Str=C3=BCmpfel?= <boerge.struempfel@gmail.com>, 
 Boerge Struempfel <bstruempfel@data-modul.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: ZR2P278CA0042.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:47::13) To AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMBPR01MB12905:EE_|PAXPR01MB8552:EE_
X-MS-PublicTrafficType: Email
client-request-id: 18e56b9e-d0ea-4d7c-9bbd-0301f7434c71
request-id: c09340a8-4ede-407c-ec75-08df5bbd8d5a
X-MS-Office365-Filtering-Correlation-Id: c09340a8-4ede-407c-ec75-08df5bbd8d5a
X-LD-Processed: d72fb47f-f4be-4915-91c7-ebd53299157b,ExtAddr
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|376014|23010399003|1800799024|7416014|366016|5023799004|56012099006|261009221727099003|261009220027099003|261009223027099003|261009223327099003|261009221227099003|18002099003|22082099003|55112099003|261022105027099003|261021121427099003|261022075727099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|10067099003
X-Microsoft-Antispam-Message-Info: K11gTk9q2pKk8FEvRDpXkJ6BPNimBBM7rgqCjx08dG1x1Pye0uKtsSkPYx0cj7kJzbukT9e/Lt+upcabIXWx++LcezpKAT2OQQG+6qQsdXJYPBeYWSka+7SEI6UFwkTpxSk36HfY/EGh7+isnNmJJjO8wTIYP0eV5FcahIO8/rc+SOITw6b3hy2JWQuwW6KsKQ5tuagQZlhDLlGp63R9rhut15UWQhqPKhNcFEeMnq0xzUeE4/I1Ot0opwhQQr6G+WzSI8Mb8iKRzBUuPOzzi0BS8bQ3AjAprwNSErf8pfzzO+SfrmythaH7QRFgHgtBYQIGJQGdprNuiPBnFyuf0iE/9DDau1TPtAEZVjw/zl5yXtonrjbUhzYl/0SufMBlmdCc16UYMZfzvMbWeMwwhPBR+DV67K7ks+ZkPsUnfnGNucgM/EzUrQgB40c/OBDnHDhnnJQHtF8kotxBbQ11dQqT9aBuEoQm+LtLKQBEzos/zYggg5zhobs9/eEgVFL4n3nD76sU3iDfCPI2y03gSX/0iatJxwsL0TgrechAapmlNv8WzvGLWAncWX6icRpdVbufXHWrfHV+7Js5RsvihyHNdzK8HqSCrUCTCqfmXEZzJ/OX4qkozgNR7Zp7T4BSN0D5BJ4ZQx2dUsaxE+I9dnH7YzHSrObFngHIYMSzljg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(376014)(23010399003)(1800799024)(7416014)(366016)(5023799004)(56012099006)(261009221727099003)(261009220027099003)(261009223027099003)(261009223327099003)(261009221227099003)(18002099003)(22082099003)(55112099003)(261022105027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1102
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dmZmSU9DYng4VGJlNW5yaGNzbDNVWGp3RFNyV21STlFOalFGZmRBdW90clE1?=
 =?utf-8?B?ZmNmbXRnaXVKcjRnR1FpenpoQVEzN2R2REROOHB4MFd0bmY1SGFCWVZRdExy?=
 =?utf-8?B?MWdORWwralZ3eis1V0x5RUhzZDFJRlFxN3g3WFBaMzhIWE9NQ3h0VFhPQ1Bz?=
 =?utf-8?B?MlMyY1hpRW04SXhwSEZtbUkyZVF6WFkvT3IwLzNyMkVIdGRML1I5T0I0SWF6?=
 =?utf-8?B?VUZOSkZtZzFsYXBSZGgwOEFicFMrODdWaFNpdGp3eE9HNTdoZGhlNHBsaEFl?=
 =?utf-8?B?QkpWbnBIaVplR2pSeEtqL3IxRnhEOUsxdzREZ3Rsd1hMUTdNaXFHTXEzMGE1?=
 =?utf-8?B?WC81M0JKYTRRSWlzNFppdWNuZzBFYWJaRmM5TmtvVGp5c0NuYXplSkxjd0Rt?=
 =?utf-8?B?WjlFTUF0Szc0QVZqdURnZVpvNi9xQkFseWJKeEljNkEyY09zcFVHRU9qR2R6?=
 =?utf-8?B?MDZ4OHp5RlFLZG9TeHJtV2F4Z2YxVHVxQUhuUWpGdEZsV09YckhsZEw1TzhT?=
 =?utf-8?B?NitVRTRVMHFEVHV0d1lENkdVemtZOTdmMElSYnFhcWxuZGpxdHNQT0lwcTZU?=
 =?utf-8?B?VE1vemwvOXdHQ2xxS2VtckVUcHpFSTZ6WFo5ZFJac1ZIOXdIV1VhNVJtWUdM?=
 =?utf-8?B?b1RQYkIwb0JyRUtVTHViWWh6SS9RVGY5VForcnZERnZXSWcrLzFzcWxGV3Vl?=
 =?utf-8?B?Uml1V0t4RTViRUlEYkdud3Faay9wUUFDeDlLaU9uSWNQWlZCa3Q4M0VvRFJL?=
 =?utf-8?B?RGlNaFdQTnpUSVpQYzVjdFhEWjViTCtNS3lpejVmM3VUOGQvdk1JMEF3NGw5?=
 =?utf-8?B?aCtZYkFjTjhiL2NHb2RhTytuQncySW5pYTRJd3ZoTjdvU0JLd04rSGdkVnNP?=
 =?utf-8?B?WWVXUXAwZkNjN1c2aGVYaEg2aERya2tKdnRPdCt1dldGbnhqall3cUxpS0Qx?=
 =?utf-8?B?QmFIOGxiNlNmb3dVZ2QwZUMxeDM5clRyT01nQldGN25NWjVNVFgrWVlZQjU2?=
 =?utf-8?B?WVg1ODZibmNwZ0xYU29iT2lzMDMwWGFHZFdkNmRzd1RWdGd1RXZVVFNZTUhw?=
 =?utf-8?B?eVNyU3FMZ0UxYkJVeFBuZUhtUTZKei8yU0YyUmRFYjRoRjc5ZUdPWThrY2pk?=
 =?utf-8?B?WURmUVYzRkEwa2ovWFI1NnhjVFJXWldFZ2VLWGRtalRTOEdaYUhwdGtBc3dB?=
 =?utf-8?B?dDJ6MWVvSEFZK25GSmpTUVg0SE1Td1pScGdPSUtZcTlPZnBBZFYyeFNJL3oz?=
 =?utf-8?B?WFd3UFY1N2dyLy9rOVFqT2x0aDJxZnpSdG55UVN1U1cxZlJ3bWFCWEM0elZ4?=
 =?utf-8?B?NUF4TWhKWUVMdCtYMjl2cnZUUzlqUlpxMzk1a3lMSUNlVmYzSXBrQ1BueW9B?=
 =?utf-8?B?SElwRy9nUFdGNWdGYUlXWmJlZjYzcW5YWXNmNzJCdDJJRmdWVERjaUhKZm9P?=
 =?utf-8?B?azQxQmJieHZsK002V3p2OStnSC9HaHNyTTB6cFF6OEhnWTBVNlRpME94MW9U?=
 =?utf-8?B?VFJTbnVqMFBJcFNqdVQyTWpMeXVDaCtta283TTk0OVFYUnF4OXpJU1picW5j?=
 =?utf-8?B?dWVMdW5LOGgxZkE0MVJaclRYRlRBZm9kZG04WlRkVHlwMms3dTRWeXRJQUxF?=
 =?utf-8?B?b2NwV1VBS2NlYUhpTXhkbTB2WmhIUzRXYU54OFNsSkRjc0R2Y1hyVmRZV29J?=
 =?utf-8?B?RVZ2cDVuUkUrVVI5aGtrYkM5VktQTThtQXBVcnBob3hadnBVWHc1dmV1NDlX?=
 =?utf-8?B?aWUraFFpYkdlNlg3aUZwc0xMNzU1bDdyamtZM2dWUnVaTWtQRDNCN2FRMkZH?=
 =?utf-8?B?TUlQM2lleGtrSzZVRVJ1bFFQSXY0NklJYVhEMXRUYmNhVWZzM3E4MjhyVXJO?=
 =?utf-8?B?eDdhR0tENjE1VWErWitGL2FEMHYySWlXNzBFZmVXQ1lvODQ0UXp5b1VwYXJ3?=
 =?utf-8?B?eXZ0cHhOVmlSV0tWbVZwSHhPdmJwZ0V0bjlSbDAwYXhOOHVMakMyK2NkYk52?=
 =?utf-8?B?aCs1K1hyNHlTME4ycDd3Um41ZkJzV3N0UStXRzVxY0lCQnBxbVh6d0R6Y2Vn?=
 =?utf-8?B?cDcwck8zdkNhazNxWlB6S1BXL0M0M1VzZnpFZzNqeUlNajlTbUtONGpCZ0d5?=
 =?utf-8?B?dE9vMFdHRytBbmdDT3gxd0E5dlhZK0pZb3VkN3YybUc1bTRRbDBMSDNWdGF5?=
 =?utf-8?B?SFhsS0NrN3I0M3hLeTdTZVoxM3VDZ0hiNUY1blNwZ3NlcW41MmlVZ0ZtMmVU?=
 =?utf-8?B?cnJnQ2VRZks0T1EvcnVRMStLN01WRHlXd1dKaXVTMjEwejlDd2dZeTAxd1NI?=
 =?utf-8?B?NXlpZ3FxWVhSd2oxdTJ4Z0dUcmUxZGozcWR4UGJxbmhhU0U5UWlYNHRTTFIy?=
 =?utf-8?Q?9hrCk5JWHEFYP8XsJnobzYBURX3Nvjz95MpsghcrLpfDD?=
X-MS-Exchange-AntiSpam-MessageData-1: ykdJT8S7jFxX2DDEbtF0pfxNzYuNVaRVjBs=
X-Exchange-RoutingPolicyChecked: FGG8UMfGmgsI87g7IFwV9G2erkns+xHU3o72us0y+dpVgodWaoYJlDNUJU7mNIvd3iGLjXQtJRpWGfeF8bJrjtBu9Tzbre4U6mt/j+FlbCS5SXqY4Jl4a22KFnTE0g+L6H3HGVowgyfu1roEOVg8Q+QEm2YEMnXqgw6PHVKbaKQZsXNMi92sDyQxAskICof51fnBf6FPy7fpvLHO6gKgBSMa+hKDleMVAsKnLigRmE0oViLWC/cXtGpM/+5OP1fStk8LI0arNf+pafNVl58xl/GnleolH+MNPUr255oKRm/hvMtuiErmGwOKPXG4p2x9WLBLmz6Kesc2Vrx8N8sSKw==
X-OriginatorOrg: data-modul.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c09340a8-4ede-407c-ec75-08df5bbd8d5a
X-MS-Exchange-CrossTenant-AuthSource: AMBPR01MB12905.eurprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 21:42:58.8860 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d72fb47f-f4be-4915-91c7-ebd53299157b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZjOqGHOziecdL/jNMq5PkVLP+Yj+6qokjuvN5/nSqMYiqLEGMif7TC0wJ9mGA8TsCxqsf58wZHOUQmgwDjnxUQcc2BFCX5sftQfS2RWCf+o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR01MB8552
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: yRAL0cRDGccmqsRlvdiPmiScy_KTD692Fcpd8-PZg8k_1797457381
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

The CAAM RNG driver lives in drivers/crypto, which the SPL only builds
with SPL_CRYPTO. Without it, SPL_FSL_CAAM_RNG silently builds nothing
and the SPL has no RNG device at run time. Select SPL_CRYPTO for it
instead of relying on the imply in FSL_CAAM, which a later patch
removes.

No functional change, no board enables SPL_FSL_CAAM_RNG.

Signed-off-by: Boerge Struempfel <bstruempfel@data-modul.com>
---
 drivers/crypto/fsl/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/crypto/fsl/Kconfig b/drivers/crypto/fsl/Kconfig
index 41de402c530..80a67839159 100644
--- a/drivers/crypto/fsl/Kconfig
+++ b/drivers/crypto/fsl/Kconfig
@@ -85,6 +85,7 @@ config FSL_CAAM_RNG
 config SPL_FSL_CAAM_RNG
 =09bool "Enable CAAM Random Number Generator support in SPL"
 =09depends on SPL_DM_RNG
+=09select SPL_CRYPTO
 =09help
 =09  This option is an SPL-variant of the FSL_CAAM_RNG option.
 =09  See the help of FSL_CAAM_RNG for details.

--=20
2.56.1


