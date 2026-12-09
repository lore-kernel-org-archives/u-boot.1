Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 102B0606A32D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 11:02:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kYjWvAc0;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=WzDYWAQf
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8ED798079B;
	Wed,  9 Dec 2026 11:02:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6NQcA3Mr1Mu1; Wed,  9 Dec 2026 11:02:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C5ED0807B6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796814125;
	b=nDjQC5CVegmBK04vLio1ftIvA3kVzTnBoBH4vQVnWleXbN0ijDJYSJpFgWlQ8r1k6GDE
	 b/tj5wWLsaNwGGLDQnjdXKnZVAiWWByq4WUB5WpgoiB6VlA+MNZtUvm7YGdRIfJhC/Dps
	 H0pFtDTt9HyPs32wcQNSjM9AJ7dPHJkrvVufVJKcOYKi6uNm8Q3qyJKRJd7u3MpA/I6KG
	 W83ZHRkgoas1rQj29Cr3JQMnlLAET2MhvuAGZpmMh7NtKKi8D8+Emy3TPP8QVSUqaH9Dg
	 NDJpNDwbqi21JKZ+ni+fM9u+8cEgYg9gyQTTDxfHDUv7/Mdqb0dQnt7XjoTCo3Vj2kg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796814125;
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
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=n+iacaeCCDw70rS1XJ2rsD9Z5z+yXXaqrPbK58i37xs=;
	b=dLcILjOarTKw43pbX9bXcECZYGxRxJiQuwA9IIa6POQFnu1Zs9cwSSVfH4EuMl5saL37
	 lbGku3vT2AxKlvn0HutLuHXuhiGilFBtzqyZIqLtfEf9S19js4y8cRac0AryWv8K6A81S
	 q7ozNcqcDOt90UaXnE8T9t6j/B8x+u0jpY53kb2dlpEyiY7/arhexdgNrAJjO0IBHYuSq
	 73rhIQ7krUn0LUBNfz9PP2q6KusCbzDhUxilIL9JmnIqGF3r8aDKU7bK7FtPoKo1J8k4c
	 Ux8LTAg6V3zjO5A+JXygITeOm03KaXp1IHBnji6Ke04JbeM9QC3AG00XMsJmea0OsNA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796814124;
	bh=n+iacaeCCDw70rS1XJ2rsD9Z5z+yXXaqrPbK58i37xs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kYjWvAc0JRohuP2PCeShP4Z9K6eFq57W6HeVZvgZHX1JeQgegmEab2dNC6bBKLUgk
	 yIp9/S7y/26I4Ogo8Nm32JstWKvUrhXrDbhnv2w6HP03Pyc0VZI0AoADtuSeDXz2Qp
	 DHm9w+l+80vcpg9CfHIj9BTzKoUz6fRomY0R8FjQ69M5f+VJx9CXaUpyAzQ4nfJqT8
	 Tv8AyxxjgI8ezB3+F2z/PUTuH4lQNeFXsMxg8f8Q+hkSyi7gb1KuX2+FEdVJh0yIii
	 cd5jkcbuGCDuJeB+d/VMrl3T3o4SYgTA1IQ23eDTJ7uj7ExBxcESk94t4suVnFvMiB
	 GQrQAWUs2L8vg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C5ED0807B6;
	Wed,  9 Dec 2026 11:02:04 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4D7441C6
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 11:02:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 32DF2400E2
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 11:02:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RROCjYFxE1Ua for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 11:02:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2F97740076
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::1;
 helo=am0pr83cu005.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=WzDYWAQf
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2F97740076
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 11:02:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n+iacaeCCDw70rS1XJ2rsD9Z5z+yXXaqrPbK58i37xs=;
 b=WzDYWAQf5L1knOgf/+9CJUUZmsqenS2BiSj3EtHJ+Ft6raUfS/tvn8IWa3dhTnHnc2hUFIFTRc4M+KJ8tTOd3qZeQIcHwFL+DhddC3WCU0JocSzmBsZZeXhQnAn9oyYr19/6ctxoHfXEbpRGBoJqhrrI3fg6GTXGu0hEgbjeqxY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by PAXPR04MB8845.eurprd04.prod.outlook.com with HTTP via P2P;
 Wed, 9 Dec 2026 11:01:55 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 11:01:55 +0000
Message-ID: <0302fbaa-3b32-4b74-847d-0136859a2946@cherry.de>
Date: Wed, 9 Dec 2026 12:01:53 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 12/14] buildman: Cope with CPP="gcc -E"
To: David Lechner <dlechner@baylibre.com>,
 Andrew Goodbody <andrew.goodbody@linaro.org>
Cc: u-boot@lists.u-boot-project.org, Kory Maincent
 <kory.maincent@bootlin.com>, Linus Walleij <linusw@kernel.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, Tom Rini
 <trini@konsulko.com>, Anshul Dalal <anshuld@ti.com>,
 Alexey Charkov <alchark@flipper.net>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Carlo Caione <ccaione@baylibre.com>, Yao Zi <me@ziyao.cc>,
 Michal Simek <michal.simek@amd.com>, Marek Vasut <marex@nabladev.com>
References: <20261204-qcheck_fix-v4-0-3cdf2e164297@linaro.org>
 <20261204-qcheck_fix-v4-12-3cdf2e164297@linaro.org>
 <179677152463.2112139.12678250920886257719.b4-review@b4>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <179677152463.2112139.12678250920886257719.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI4PEPF000001C9.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:808:1::856) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|PAXPR04MB8845:EE_
X-MS-PublicTrafficType: Email
client-request-id: d4981009-7e0a-4a45-a71e-3a6651cdd516
request-id: b26c5ed2-9de9-479a-5cb1-08df55e3d5fd
X-MS-Office365-Filtering-Correlation-Id: b26c5ed2-9de9-479a-5cb1-08df55e3d5fd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|10070799003|366016|23010399003|1800799024|11063799006|4143699003|56012099006|6133799003|261009223027099003|18002099003|22082099003|17002099007|261022105027099003|261102123227099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|10067099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: ekWydnAK7G/jTUgV9hlSTLzfilH3rnF9lgMmb1+IIFBeIY+QReUq2cTpmrwdf6ZO1kAHVtnq5L1Skd8USBZgmHTzIe/akROzt4WsW/HjWxeMQAibmEuNxaV45t5K0M6Xpa6IJbCnjpsikPvhI9RYumJlaSyxGWRkXXOzdAsEZtB3/5jmxhvDqtbSZDxOakiHriAS/q5yx/vZOIRCwDGaIt5CaMlStuovpQiCUvG+MaruYHBpLatVeQ8xm95PQhqUVqEz5TuawD1zuO4VrzIiTal+YNYQ4hwOKxReFIwUtd7tm6eB7a/EM33xQuLM7e7Y3eCvAXW5QTE/qFKNg1+T31RmyqJmfanKQQQau4hSTedkI2cEACVyXj+j+nORX63DdnJ9noaVVmh41nzVg1MsPuXgo7P/B5gVoAAf83Le5JeTpjSLbRq3Vt0ETRfvtlBii5BAIGtqayxSBy9AMcQg1bw5AuKeDVwytT+Zt/p++4BqsgwOnyxZ7w6a7J3wZq5OLzhWa9ozx5qqepjY5lX0UHkLsAnh+/Knbqaz13og99KDlOGEvnroW29Fzw2e8SYiL8zF4z+bLlnop+7q90Y9ceIoJB2fz4aXKlwUfBmRRaB22xUrF7X1fS33vIoomrTjSV++fcIp81TCLo+9U7po4rNosxSjhZxkqIApgZHlXtc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(10070799003)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(56012099006)(6133799003)(261009223027099003)(18002099003)(22082099003)(17002099007)(261022105027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(10067099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Rzlkd3d2Q2QwVHBnTU9LOXVLQjdJODdrWFBmUVFrbHdhMjlZNkpFRG9KUlg3?=
 =?utf-8?B?THMrYmovck1qcG1PNEcrMEVNam8wZXZ4eG80b1FFQllTMnBiWE0vTkNHVUxE?=
 =?utf-8?B?Qy9rV1JaV0ttNGRrK1JBeDl4MEd0SS9zV2FuSEE0aWRzajZnSXd5VktYT0tX?=
 =?utf-8?B?ZnNweWR5a2sycWwyUE1EZVpKWWlwRkF0TDNmS2NaNVJvMWdNM3NNNjRUNUJr?=
 =?utf-8?B?eXdwT3hkdHJwNU85Q3pDWktZV200ZzVhYVY5MlBvVGM0MDJWSmNlcUphWWRG?=
 =?utf-8?B?Zm81UTU5am5IUGs5RVlneDdNajNPZ25OMkFlaXdaMFlQbVArbGdpTDhiUC9R?=
 =?utf-8?B?OXByeWFZTFJYbDdPTFBxVkJPcktyQmQ5TUpVVmhkMThaR1grTjlDenczc0VU?=
 =?utf-8?B?d3FhUnlyMUhRZXEzYjBKblczZ0NDZlMyZUlOdythUmt1bDlEZllzQThzeFcv?=
 =?utf-8?B?Q2VQK2N0ZTBHcWJQMVJpeUU0elljc2V6UG10RzFoWmw0dTNDeEo1ejNNS0pR?=
 =?utf-8?B?SGdrejRtTU9LQXJMSDJDUTlqTXJpVVBWWGNBbml0TXhpcjBtTmlLa3l3cGdt?=
 =?utf-8?B?bEg4R3hYdHU5VEpoOUhOM2JjQUFpeit6MkJScEhPVmhVVnV6UisrRjIxNmZt?=
 =?utf-8?B?dzI5SlRDcGoydGFsZi9Bc2JQYklCOGxhdEFOSHJwTVRIUnhqQU40d0FvR2hK?=
 =?utf-8?B?VXRKeERpcjgyeHVMZ2ZiYTNIZnprV3lTbXB4b1RzaGs5amZaT0plaEdYdm9S?=
 =?utf-8?B?SVQ1YTZMNWswM0tveGd5RU43OUZiRjlRTmIxTW84WXl5SlZqMDhFUDJvOTF0?=
 =?utf-8?B?NXh1MDNHbFdQRVZIeng3aEN6ZTNyVHo2Q0pPL1AvUmNmUW51eDFBMjgyK2JI?=
 =?utf-8?B?MmNqckJXQ2FTTlQwZEV4NTNGV09udTVWZVhNZ2xVVjhXMTN2R2hqWnNLZENF?=
 =?utf-8?B?bEJJR1BRWTFrQ1g4aHQwYlNWRGVnamVrQWxDVDVzM1lnZnZtS3lhTFhLUnIw?=
 =?utf-8?B?ajNvUmVBS1A3U3dpRk1xM1lTNGhSWlpRdmFHT3ViUzR0U3RhZHdxcUF1OE1F?=
 =?utf-8?B?a2FaRVFxQkJzZTYxOS92RkNCNXRCdkdJTTNKRWVuMkNYYzJEeCtBNmh6dlJ6?=
 =?utf-8?B?S1YyM3JQSTRHWlRtQWpQNGJLUzVmdUtSV3BuSnVGaHQrZkhUUDFodllPbnJO?=
 =?utf-8?B?c2NFb3VLcjFOUUtxZUxCTXJxR3FTVXRkTGFwZWZieFF2TFEwRjlmWk84dFU2?=
 =?utf-8?B?ekw2bldRVVRsVjJ5WmNOT2VKRGFUdGg2Y0d4M3RsMWNObGF6R3hicEdQc2Y3?=
 =?utf-8?B?eWRoNmlnS0dmNHBqZFM4R3l3bkRHNUN6RVRFd0dZeEZQaktPM0FvWG8vRCtQ?=
 =?utf-8?B?S2toNUlPWU5ieGVSTnBwZVdMRWU0SGFzNHNMdmsxV1Z6MHZ6NkNSV1QrZ2Rp?=
 =?utf-8?B?dWtXSlk5VVRsNGZoVHlJL2FUZGhSK2V2YzRyK1NjNjVMTVZYWC9HeHkyOXNF?=
 =?utf-8?B?aUoyQThuV21WUzFiYlFvU01vbHhlTzlRVkFnZHpWR0JkeU1pRjVvRythdmt4?=
 =?utf-8?B?clR1VUFaUS9tV3A1c1dIMi9NNmtxc0JkUjBmRWVGQXRzcGhxRzlidVQ3Z0xN?=
 =?utf-8?B?TXZzTWcvMExrR004MVI2ck8wMk1QOGY5OWkrOWo5TFBKdXQwcDBHSEFHSXRs?=
 =?utf-8?B?dXpsVzhxY3RYSFRUWlRtYU50ODgyR0VHRU5ZTGhreWlRemhUbGtaL3JNSUht?=
 =?utf-8?B?VmFnNXBIZjA4RlJkN0FSMTRiQXlDdHN1R0JFOFp2MWVLKzR0RWYzRGdyQlNY?=
 =?utf-8?B?dU80WXRSQk9icXEzUnM1WjJ5ZWtTZk1kQVRJdXpEanJRK2ZMSTVNL0JGeXNr?=
 =?utf-8?B?enBKaTlISWI0TGFvR085anBtVmpSSmg4cngyRHNQdWZrRlBReVFwd1ZOb0lL?=
 =?utf-8?B?NmJiZHBray82eTE0UHRUdi9ZTUNtbUI4aGtwVndjVXJtKzlCTUlON3pnQ3dw?=
 =?utf-8?B?UkIxODQ4SU1Od3ZSTE52cDlYVHZzNnN1Q05DZlF6Q2Vwd25XMjdCd3ZySzVC?=
 =?utf-8?B?SDRoS1orZjBVZkZjQmJEWFZXbmZQbHp3b0hteTRnTUpJZUY3TVlTTWZxdFdB?=
 =?utf-8?B?dTRwZjdrcmRnS3hPdkJ1ZnMycVpvNmRqWTlSY2pBK0Z2TUZxeUdIaENtTGxm?=
 =?utf-8?B?bFFxdm0vMVB4Q0lOMWUvQkxMVitrcHhRVHV3YkVoQzR6VXozVnk4enViQVhk?=
 =?utf-8?B?aG9tejVCbjdiY2k5RndiRXd1SGpnakw0WUUxVmhWMEhTb3BBWmxIQTNtSEVD?=
 =?utf-8?B?TEx0M2J3bDZFVTR0eS9vcWNlMUlTZDAvZ3ZReklRMmljNEVmcElncEZtcVBC?=
 =?utf-8?Q?OHiaWy5JhEi65VDNWig03tjyVEftkqgS25EKqB33SPIzv?=
X-MS-Exchange-AntiSpam-MessageData-1: /lYCtik36ftAFg==
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: b26c5ed2-9de9-479a-5cb1-08df55e3d5fd
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:01:54.9004 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BIMzw21ldiMs8Q9gkQccQYaEIWk7SD8F9obP7X9bIHYVe3gIMSA8wt43z39gcaMNUmFe4iYSMtyiugyGYJGXnku853OivBZZiMOINI4VI94=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8845
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

On 12/9/26 12:12 AM, David Lechner wrote:
>> Allow the use of "gcc -E" as an alternative to "cpp" when set in the
>> environment as the value of CPP. Accept it as a valid command for
>> running the preprocessor and adjust the test to not depend on a fixed
>> number of arguments. Also split it into parts for constructing the
>> command list so that the validation for running a command does not fail
>> when it tries to find an executable named "gcc -E".
>> As well as -E accept --preprocess. Also accept clang instead of gcc.
>>
>> Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>
>> Signed-off-by: Andrew Goodbody <andrew.goodbody@linaro.org>
>> ---
>>   tools/buildman/boards.py    |  4 ++--
>>   tools/buildman/func_test.py | 11 +++++++++--
>>   2 files changed, 11 insertions(+), 4 deletions(-)
>>
>> diff --git a/tools/buildman/boards.py b/tools/buildman/boards.py
>> index 5d5d3a3822b..1e871c9921d 100644
>> --- a/tools/buildman/boards.py
>> +++ b/tools/buildman/boards.py
>> @@ -12,6 +12,7 @@ import glob
>>   import multiprocessing
>>   import os
>>   import re
>> +import shlex
>>   import sys
>>   import tempfile
>>   import time
>> @@ -244,8 +245,7 @@ class KconfigScanner:
>>   
>>           temp = None
>>           if b'#include' in tools.read_file(defconfig):
>> -            cmd = [
>> -                os.getenv('CPP', 'cpp'),
>> +            cmd = shlex.split(os.getenv('CPP', 'cpp')) + [
>>                   '-nostdinc', '-P',
>>                   '-I', self._srctree,
>>                   '-undef',
>> diff --git a/tools/buildman/func_test.py b/tools/buildman/func_test.py
>> index fce615ba8b8..4122e7cdc51 100644
>> --- a/tools/buildman/func_test.py
>> +++ b/tools/buildman/func_test.py
>> @@ -378,7 +378,12 @@ class TestFunctional(unittest.TestCase):
>>       def _HandleCommandCpp(self, args):
>>           # args ['-nostdinc', '-P', '-I', '/tmp/tmp7f17xk_o/src', '-undef',
>>           # '-x', 'assembler-with-cpp', fname]
>> -        fname = args[7]
>> +        # If 'gcc -E' is defined as the preprocessor then the args list will
>> +        # have an additional item, '-E', at the beginning which changes the
>> +        # number of items in the argument list. In order to guarantee picking
>> +        # up the filename use -1 as the position which will always be the last
>> +        # item
> 
> nit: Comment seems a bit unnecessary. If you know Python, you know that -1
> means the last item in the list. And the existing comment above already shows
> fname in the last position.
> 

Maybe the last sentence, but I feel like the first is important (I 
requested it to be added).

Cheers,
Quentin
