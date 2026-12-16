Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B0B7606A699
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 21:43:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zNMO47Vd
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3F6A060EC0;
	Wed, 16 Dec 2026 21:43:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GVLAx2sEG1x2; Wed, 16 Dec 2026 21:43:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6779160B42
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797457380;
	b=j4JpxzlOFaIglpa0Qdje9UnbLNVCS7JsZ99v9i8pUYDmu/ZOKh2D9sNkL1DqVpNaYgsm
	 dvxBCVvdob7EuHk61XMYXU5Q0bl9dgBbwiEveSbfDPvt1VL96gJxcsVWqbI5ISmWdcl6J
	 kqvRSpURmkGw/y8n+K9+CmJH428KTHgM1u3FZrZ5iJ7O/MWtjfAn0Zokwx4GUHEtsifjX
	 9aJFA09IVcq6nHR4VG/d+777fgk8fRjedF76OFP/oeqiOWlFjYzUsset0HygeZ8s25GgP
	 0fNBHe7I5hq18RkYBK+Gjob+CQyCjOgTWwlBPSAuLleKle3CPFWx0rTs96A/+KhBMTQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797457380;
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
	bh=cTdKibhb3WZlqXsxo8KGnT20lhx8afNFkUWBpdLzjGE=;
	b=SL/cSy+tqk5KjMD3XOnQie/iIZ0X0WZxHwblvROISSefcHS4MEruBdpjE4jhIqar3+j7
	 NcAcxS71sXefxSBpmqGqJA1sZ9CiF6ncjY66kT76PIaTMR/Ga19mEmVT2eVLKSCUP7rjy
	 M+2aGldm+T2g7zJc2ggb194SpZxCclutXSYLd3lzprh4drdi/NXA2Jc3wXgwWjv17VtIM
	 OozJYum7/1ZV8s7TdPqwza5A7D5ojMSWcbXdmwjrqZS1gtpx/gL9/Wv5Gf06HXbSWc0+W
	 Y+7sDU8sGNmHau8X3onKefGlA6g8a347qNq6eA+gT+dSuTU7VB3MJNKlQGvuz7eqoHA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797457380;
	bh=cTdKibhb3WZlqXsxo8KGnT20lhx8afNFkUWBpdLzjGE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zNMO47VdwWu0xFhSQoLCE/M3FkWyy68GV0pKI5jDB3x51FdqKWVBC0h/UdnOmxGL1
	 fJI6Q9gcQ2hdpOCWlwnM6DUZG3iLFqx+3MEUneYGHmCpuRx4z7SKfT2kTuXG/zm+Wh
	 2j4OAiKUadeamEVnEgDLmQFi+MbqDGxo6rgADZyUhxBDzfmWDp5vG+vYEzJpH7Un7T
	 yGaegOOEvAxc8bI01UfLzi3jop7vOoW5gAgfIjWKsQ/fupnNHr4rZ3jBom8+joNKZs
	 SaKdvDgvbiCDIRzz5JL3EcKvhJwfSfhoLS8v4hWf7tVsC9QUZSmEIaaC/RMGqSvwho
	 WBwcxrLIU3JHw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6779160B42;
	Wed, 16 Dec 2026 21:43:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 501E3372
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 21:42:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 41C13820AC
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 21:42:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Tf1JLwI4gEWZ for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 21:42:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 46D5382025
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=194.104.109.119
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=194.104.109.119;
 helo=de-smtp-delivery-119.mimecast.com;
 envelope-from=bstruempfel@data-modul.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=none (p=none dis=none)
 header.from=data-modul.com
Received: from de-smtp-delivery-119.mimecast.com
 (de-smtp-delivery-119.mimecast.com [194.104.109.119])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 46D5382025
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 21:42:54 +0000 (UTC)
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazon11023100.outbound.protection.outlook.com
 [52.101.72.100]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 de-mta-75-TSJB3ZOGPXqJgdPfsQ9Tyg-2; Wed, 16 Dec 2026 21:42:51 +0000
X-MC-Unique: TSJB3ZOGPXqJgdPfsQ9Tyg-2
X-Mimecast-MFC-AGG-ID: TSJB3ZOGPXqJgdPfsQ9Tyg_1797457370
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24) by MI9PR01MB838908.eurprd01.prod.exchangelabs.com
 with HTTP via P2P; Wed, 16 Dec 2026 21:42:48 +0000
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 ([fe80::561d:c9c2:9299:e2fe]) by
 AMBPR01MB12905.eurprd01.prod.exchangelabs.com ([fe80::561d:c9c2:9299:e2fe%5])
 with mapi id 15.21.0688.009; Wed, 16 Dec 2026 21:42:48 +0000
From: Boerge Struempfel <bstruempfel@data-modul.com>
Date: Wed, 16 Dec 2026 22:41:47 +0100
Subject: [PATCH 2/4] nxp: select SPL_CRYPTO for CHAIN_OF_TRUST in SPL
Message-Id: <20261216-bst-main-spl-crypto-for-sha-hw-accel-v1-2-7e05b30f6bc4@data-modul.com>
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
X-ClientProxiedBy: ZR0P278CA0040.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:1d::9) To AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMBPR01MB12905:EE_|MI9PR01MB838908:EE_
X-MS-PublicTrafficType: Email
client-request-id: b32f1c14-f0bc-4f6d-aa22-b53ac3652ce6
request-id: bf0832c5-be42-47fc-203d-08df5bbd8707
X-MS-Office365-Filtering-Correlation-Id: bf0832c5-be42-47fc-203d-08df5bbd8707
X-LD-Processed: d72fb47f-f4be-4915-91c7-ebd53299157b,ExtAddr
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|10070799003|7416014|1800799024|55112099003|22082099003|18002099003|10067099003|261022105027099003|261022115727099003|261022075727099003|261102123227099003|261021121427099003|261028144727099003|261026140227099003|56012099006
X-Microsoft-Antispam-Message-Info: bg/wFM7SRlhn+HHajZIVMMMnQcL2vLsRPLDglEDyzNY8F39d1vfOgyCX8J3DF27jsq3ICh6VUagqPDJfGY784UmNe5XJcCm957ca6EuwrDe1fuuisOyVPMxgxHJj0q57S64pR+gkZlSplS3TepXmpdUmtY3Q/5+vxEggsbcZsCWWYBFQ1kCumRM/heKbclHXXmL+CuuUHoH4lwLaddojtKDsvDaXpbgb9oM263nWn84eNniB8umfwNuu4k6CCl12CmGHcy52DYXpLBWT8VxEZbxkSKFBS/+wOPbPqiS2wtTbrSUgd4oBeGoksRoFwVhvme1O5c743NXbN5AjO/7N3Qr8B+MLGnzXMi4droXD9BpDQcFMc6EZk0ngdpQBq02HB4eTuxU+Y4/Lt/Ow9xVCG8rVmGWPzwFE+TuqfabdjTEU9dR/1banG6eJOTMBh6UUgQfD0xPBdGP4GMf1iEmmxo4QtHzoHYxJPyU7cql9wUpVHC1bg+qlkJa0+8CByaB/UupSi2h0VjGwCQ3odIYBEMe6rOa1GhMKj3omBP6kVB0wrLu7FG6W771x1fBIm5FwXGRWKPMCal5DAVZ1Qi2kGuTL9LOmk2JYK+2yuZFm5j7yxxTZgzWuS8TJHhrUbIs01SndaZdVY5uXN+rtztIl3A==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(10070799003)(7416014)(1800799024)(55112099003)(22082099003)(18002099003)(10067099003)(261022105027099003)(261022115727099003)(261022075727099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026140227099003)(56012099006);
 DIR:OUT; SFP:1102
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?b05UTFNLV1YvTU1CTFRUWC9yc1NCNFJQOEdRV2JYYXJUKzJxMFM4am9WVkZk?=
 =?utf-8?B?MWF5eHNnQjBCbVovTTlMQWFyYUt3VVA3VmlzVmVQVFdZdUppMk9vbGRVNnl5?=
 =?utf-8?B?RHdaVlN5K0h2T3oyNTNtNEFTMzdFamxaR1Q4bUdwbFBmY3hTVW9zREl0VE11?=
 =?utf-8?B?bi8xV21XK3Q0U0htWW4vUFJlTEsvcHpZc0FXZUUzVlhWRXgxbWJjSlF5Q05L?=
 =?utf-8?B?Mmd3WU4zaTM4dVVQZ3A4VGFwL3E3cVB0M0VORHFEenZvM2hFUVN2cmRNU0dV?=
 =?utf-8?B?QVhIL2dBVmZ5UmZDcE02YTVDODM0QjRSdFBjcGVZMWZKZkU2U0RvVTB2cFM2?=
 =?utf-8?B?ZTNRTXR0K0Jka2c5NFh1NTl4ZVFYOTdENzBZc20xaWR2cWNRcmExbWlLSSsw?=
 =?utf-8?B?bzQyY1U4WnFyNkNjRExPbFczSTdINGVweE1YUU9LVnZBck5rN1MwbjNjeFpi?=
 =?utf-8?B?S3hoOWRENWdNVzd4VmhsMzBGeDgwNkVwMHFDVDFaT1RLM3ExUHIrMmIyNC9N?=
 =?utf-8?B?WmR2QTJmZkYrTTVJOEtIOUVwSnQwa0d6TnlCb21ZMUdTZnUyTkRUMXpSMTRx?=
 =?utf-8?B?Nnp5VjNUWW9keW5iWis5L24zaXlhc2RnZjdmWnZxTytEbE15eTBGbTRqTXRt?=
 =?utf-8?B?RDE1L0VSU3d4VmpSSEpBU3g0MlNBSWFNTFhodG1ab2doay8va0pUQVEwSHlx?=
 =?utf-8?B?MlpDK3R0cUJVNDUwR2R0RVpmTGU4R2tiZk8rN3pGQWl4REkxSWtjTmYyaXRq?=
 =?utf-8?B?Rk9qazQvQ1pOY3FhYVRQdG9sRWZpTmJ1SjA5eGU0Z1BSUEJ3Nk01aEVacjh6?=
 =?utf-8?B?ZDZXUnV3dU5mWXkzWVNrbVE4ekYydkNXMzRhL3AyazdnN1FEaC8zZmwvUDgv?=
 =?utf-8?B?aHBvZUZXMDlWYUxZYVRaWnhIVS9TMC9JZURFUzAvVDZVb1JWMldlVk5jUkpV?=
 =?utf-8?B?c1RZSDB2emxSSjg3enZaTWM2ejRnUWZvMUVBZHJlUTZ3QWx2MXpSanBPNGc0?=
 =?utf-8?B?VjRDQmRJQktJbDU1NTl0QWMvNVZXMUdyaWVuc3cyditzellvcThsZVBqMEJG?=
 =?utf-8?B?bHFHeWQrRDYzdExWRGVWRjU2eW40blErUGhLQThNUGxYQzF3NVg5U3U2QVRh?=
 =?utf-8?B?citTeEtKamVnVTQ1Q3ZTVWI5UmxsQU5ZZGFIYTVXVGQwTXhJdGd6ejgwZGNq?=
 =?utf-8?B?cW13TEJJNHJUVjFWZmR6Q0V5SEo1UStNcEU4WkN0NFF2TVowVDZKMUxsSUta?=
 =?utf-8?B?M0hHcmNSY3JpK1VQckpPRE9ZTUQvUzZHRDZ4eUV5MjBWb1NpZDRUa3BTMjMx?=
 =?utf-8?B?dlluWUFOQkxFZFAvUGFoT0tENjhQLzcxZTBhTFA5dTlHYmhqQXBLSFEwVzJK?=
 =?utf-8?B?UEFiZisxWHhpQ1NhVnFwZ2ZuRVVHRm1WRkJmdFV6UVVZNlYwVTBBZlBCQ0pO?=
 =?utf-8?B?TWk3eXlYbjYySmx0OGl1bWFnb29kc09ybkdTNWFGdW1MdnpmNjd5ODhWM1Q0?=
 =?utf-8?B?cnI4NHZXSFNaY1pKWVdJVkRNdWR4UzVFY3FPMXZ2VzJTTWUwR2NrZnJFa0NY?=
 =?utf-8?B?SnMvQ1RyTGYrUVk2ZisvMnJQRU5lM29rQzlNSEJxUGRYcWgza1JQblJWTjI0?=
 =?utf-8?B?WDBYNjY4V1JSaGIwWUt3SDdUSVRYMm4wOC9EemY1dUs5bVVQVGQzKy94UStu?=
 =?utf-8?B?bzV2clh3WlJDbXpYMXBxUndFMmZ3ZE5HNTUrN056WVlpbHNjQS84M2Z3RTRI?=
 =?utf-8?B?aTk1WE9RcXZnM0Q0Sk5EQWJ5SFdWM1NvM1JSNElmV3VMMFVjOHRmOWI0NHNY?=
 =?utf-8?B?cXU5dmhucTVJOXV2UHlBU3VSdGhJRFVsT2s5OGtPb1VOTG1ORGJuVVV6REhm?=
 =?utf-8?B?RXdUdzU0K1l1YTdUSWwzTmtab2ltV0VvN3J6Sk84Uzhab2xDcUNMK3lOd0c1?=
 =?utf-8?B?UGI1d3JVaFhoUDRQcWp3TENaVWFodi9TRDhGdUJtRU9CK3JZdzA5Yi9XVHVn?=
 =?utf-8?B?YUQ3TWh4bGZ2NGdRWWtsTm8wUlJBQXViT3doZEdkMUZLZE91aHU5aGp5Sjdu?=
 =?utf-8?B?d1JSalFJZGJCN0V6T1VvUUQ2NmRvREJaai9DM0YwNlZFenVLY1htWHM3aGZO?=
 =?utf-8?B?WEZVWGFwcVQyeEFEUWNvRVRleG5MWGNMV3BZeGFXK3pYUFpxc1Ztb1lLR3U4?=
 =?utf-8?B?dWQ4ZlpaZUlIclUrWHpKc0dPUitwd1VTdzhVVkFLSFArVmk4elRHdEpjMGZu?=
 =?utf-8?B?WXpOZG80enZZYkw5TVlkY1FNcGhsU0dpU0VnazhYUFN5U294T0ZXNkN1S1Ja?=
 =?utf-8?B?UTRycWlad01DSUR5SVp2RkJsNVJtQ01ES0U5QWFyNjNrbnZ4MlFQajg4SDU5?=
 =?utf-8?Q?EODGugee/21rseO6XIIc2LZyfPSz1ACF6E/Qr1qO3h+w1?=
X-MS-Exchange-AntiSpam-MessageData-1: RgKgM5VuGRGLckbos4Rz2Mr9GgMZr2jSk5Y=
X-Exchange-RoutingPolicyChecked: UK5imwvefxJT0mZ49ZLO1EyBzgRHtJXUiQUDvS3euW9+aHXy1lU48Ev6brXZ3ji79gfyMEbmKNr7I7gBhCzQRe9/hHQeWoql2051JLhAmPdsX6Q3KvQfwlzcT4uYeBgb5wb4EjyI4+oNNCKeai6BfN/SBLiUOrXdZrF0hKCMCqQ4taFthum0d4Wqw9pR0nGkO7k/Mqb48j1mjCm8nu17OLY4/apxvpcY69VqKPw8yD+9zYJdcUGgO2JIESXxfQjgcHclqoBWcZ8IjZK5rxe563s5yIHfwMbzx91uGlV9nbbgqAXAa3+7TEW9KmNYCd2d91OfQ/OrsTAXC/pLSFSoQw==
X-OriginatorOrg: data-modul.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bf0832c5-be42-47fc-203d-08df5bbd8707
X-MS-Exchange-CrossTenant-AuthSource: AMBPR01MB12905.eurprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 21:42:48.2772 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d72fb47f-f4be-4915-91c7-ebd53299157b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OSgfKj5lLRK+YT5b5+YUGI/jjjuMP+aqtwt16vsM9AxbfUEaKPyMvw6liN7ZKpCrFXefGBiqfeIFt/RQFeRHW/POlOdg/29GTOTg1BX/k0w=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9PR01MB838908
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: MX9L6dsKFavmvxHhr3qERtngZ-TVXjYEBABOxWv7D84_1797457370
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With CHAIN_OF_TRUST, the SPL uses the RSA driver in drivers/crypto to
validate the next image. Select SPL_CRYPTO for it instead of relying on
the imply in FSL_CAAM, which a later patch removes.

No functional change, the resulting .config is identical for all boards.

Signed-off-by: Boerge Struempfel <bstruempfel@data-modul.com>
---
 arch/Kconfig.nxp | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/Kconfig.nxp b/arch/Kconfig.nxp
index 152692e3230..7a721e64126 100644
--- a/arch/Kconfig.nxp
+++ b/arch/Kconfig.nxp
@@ -21,6 +21,7 @@ config CHAIN_OF_TRUST
 =09select FSL_SEC_MON
 =09select SPL_BOARD_INIT if (ARM && SPL)
 =09select SPL_HASH if (ARM && SPL)
+=09select SPL_CRYPTO if (ARM && SPL)
 =09select SHA_HW_ACCEL
 =09select SHA_PROG_HW_ACCEL
 =09select ENV_IS_NOWHERE

--=20
2.56.1


