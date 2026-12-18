Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20511606A334
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 13:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WQn9bKaj;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=CJwFIiPr;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=NZPEMhrQ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id ED986410D8;
	Fri, 18 Dec 2026 13:27:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id upywJ1vs71P3; Fri, 18 Dec 2026 13:27:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 32DFD410DC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797600479;
	b=a9XDqwyWVH+S5Zc2zfcuAusMtB0bE5YlwRplyJzu/vEuSKeU3YcvR8vvb2L56VhnnPwJ
	 +nOWppWsv1e0M0Q1pV5q3LzhVFsLGUznfIBEVe1pqfzpYez2bl81O/BRyHR5hcwr8rZe6
	 IUrAmoMhN371IxubV1UZfYIHC0qtCh29Vk83bZbpBLVVsnpSjkCf40T6s1z5Qex7pst9s
	 o+Nmm4QO8KbHSOcnJO7l9OKD6mcIS5W7Q9xqVivjPTC/7F7fXyzg5tAoMR+wZLoSuFDCt
	 u+uZxNrSvKWCJ99/vr5CSU6mMyzpUSKOSvc9wSiQFyZg3HLZ8Bth+HD5DRQBcoIWtWg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797600479;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:DKIM-Signature:Received:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ZBTOxyfECOZu5XU6y56uIPkDOADmAWZh/Vg+h5e2/3E=;
	b=SVT7ShHp2sVYjd/y9vIl1dquYfhA/rJxtVhaxDEHueSGIv7no84Q8MRqoSTpwhq89bf5
	 R0xgHQs6X2mh78dpw5lQg4P2Rp3aFxii/XIbAv6gekQSvh+Xf/wBGWZZ7Ed/NE/4kyuhp
	 gQRU5Zpy3IowhNnY8w9rv0///L7QJ+KZDnwk3JGcnz9AQfGAdNTAPovmqzs/Db0WgthVM
	 9NhrsmC0WcfgF2NLnaBQAuvU0veLZVbqeEI+Rg+B6UjFn6NzZrHzNjgEewX+UHhN72vpE
	 Qao/CQV/wHKxVNA37te8DlFYMgW1MXx/J+o64oGAIR8j5VJisGJuSXc+zHT029Rd85g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797600479;
	bh=ZBTOxyfECOZu5XU6y56uIPkDOADmAWZh/Vg+h5e2/3E=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WQn9bKaj+ClZRQbte3SQ11QpJ2BoZII2k9VaFoXnoOIyzfM0bOR4QS2xSUADuVuyz
	 kd6dp7ubt9AJKs4Mb5cpHfn2pW0zqIe3axCSRcgygoHg3lzF8pRF2f3XD+UPgof82T
	 GywGBgNKc2qQh+CjGED7agw29a/U0G5F/TIwmXeo0AK7uncFGcrNNZnyCDtegkC7CE
	 vnN65nQyaUb9eHsdgO5a0+1ybEowadfgbJ4BLeOhxGZn8b8tG3DQjmTS+DNUIQlHBi
	 M2Xx5XxRBFWmSO4X3VPuY5QjgENW/dWm39dlMZ4NFBpqetgb+FDMz6Cn+w1f/N1SsF
	 cqrMTG5yggvzw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 32DFD410DC;
	Fri, 18 Dec 2026 13:27:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6309E364
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 12:53:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 481E3402F5
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 12:53:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qtClwil6XskJ for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 12:53:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 11F7E40128
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.139.77
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.139.77;
 helo=mx0b-00128a01.pphosted.com; envelope-from=nuno.sa@analog.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=analog.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com
 header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=CJwFIiPr; 
 dkim=pass (2048-bit key,
 unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256
 header.s=DKIM header.b=NZPEMhrQ
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com
 [148.163.139.77])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 11F7E40128
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 12:53:31 +0000 (UTC)
Received: from pps.filterd (m0167091.ppops.net [127.0.0.1])
 by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBi8F73648977; Fri, 18 Dec 2026 07:53:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
 h=cc:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 DKIM; bh=ZBTOxyfECOZu5XU6y56uIPkDOADmAWZh/Vg+h5e2/3E=; b=CJwFIiP
 rTG0H17Njlg/KHgrffBNvQyVrutIkGgfPV0BvMOPVq5X09bJS0A2J9JI8ibbXxmp
 OHaEliBfndVrpSJ7FGQKEVhkk3/qlExFAyDOMCwZtc6XJtSVi5jPSQh9QCvrVszr
 9yOQpHaJPsEUxaqFK8Meh7O3Hp/ACcyK1RMJf1H1kUDusACWLAdCQwdT+zEZYC8j
 ljw//FAzrHGvXatRXRtCmIEoNM/PcYSAN9Obvov3Eq4nMDrV5noh3NmU7ZaQe57e
 uSkmYu16wHElGBHDQ7f6aknMqPw/W5Qj30lF3Az4Sj6eQCu9a2Ey78YQj1+gvdeK
 QwvftkAFCyBfdFQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=DKIM; bh=ZBTOx
 yfECOZu5XU6y56uIPkDOADmAWZh/Vg+h5e2/3E=; b=NZPEMhrQicPqFOjsH6IBb
 eul9jigSsFRi2LQF1T7DONyGWylgaPHBXoiof/cnJQMVwsLbt393kbe/RGVY0U8i
 WeIyF4Ho4MfJJ8j1uzEMLjKWxa98+kNjf2EII6jeSrTIwpr+TLTrCP1GHLK21m9j
 VNu6B5eHLs6a/D6F65FOqm/gL21ZDtkgF68qFSsD2OuxDwir7ydsW2LWq19oaa9u
 bzvLhTZf6P1nF0qzdx6J+Yo24vEAhfbau5OuZ3P+P/LkqIzDh1HPTDwT6Y/p31Fb
 6kJqL1IwWAeOv6DFe1G9AIC2eFPZ2bVDk0BCyBgXT02jzv2icYpJgN8O8gsOIh3p
 w==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11013061.outbound.protection.outlook.com
 [40.107.201.61])
 by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jkw1xtjxh-2
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 07:53:26 -0500 (EST)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by DM6PR03MB4953.namprd03.prod.outlook.com (2603:10b6:5:1e9::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 12:53:04 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 12:53:04 +0000
Date: Fri, 18 Dec 2026 12:52:59 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Julien Stephan <jstephan@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>,
 Qasim Ijaz <Qasim.Ijaz@analog.com>
Subject: Re: [PATCH 2/2] cmd: clk: Print error codes from clk_get_rate() as
 signed in "clk dump"
Message-ID: <20261218125259.1c139aa8ebf76f04@analog.com>
In-Reply-To: <CAEHHSvZMGD_iwMU9vjv7zEL1-M-3Vj5xRrKphcVaS5iT8owASw@mail.gmail.com>
References: <20261216-clk-dump-display-error-v1-0-b8e6df0e7247@baylibre.com>
 <20261216-clk-dump-display-error-v1-2-b8e6df0e7247@baylibre.com>
 <20261216145028.00e4f36621e55352@analog.com>
 <CAEHHSvZMGD_iwMU9vjv7zEL1-M-3Vj5xRrKphcVaS5iT8owASw@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MR1P264CA0072.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:3f::13) To SJ0PR03MB5469.namprd03.prod.outlook.com
 (2603:10b6:a03:28a::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|DM6PR03MB4953:EE_
X-MS-Office365-Filtering-Correlation-Id: 914a207f-2190-4691-251f-08df5d05dabc
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|261022075727099003|10067099003|261102123227099003|261021121427099003|261026140227099003|261021123027099003|261026121527099003|261028144727099003|261022105027099003|6133799003|56012099006|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: MvCiXDhAZOoo2fSOHxbpibtVXdh5rleQMi9TfyE6vDye+cauT1PIi3wB+smpr6HNEtuWPnpq9dmiQNQmrVo2b+HlSBJNP14k4e/BzqyyotFhQqEWWqnfT8oy1xXlnzk2wMG4OT50hVf8rXK4I4kAndz2a1EvhgKvlKKWmJBdo5XnPMhLVHarMc4gIGeA13OQIQWSIF1EA8UCoMKH/smQjGMVaXZzDAfNOfYnMxeTCjs1nGyQ0cBH5444AELw/8Lsh7a6ARpLHh3o5S/Al4D6uuxjgIxKUtrYd2oqKoG1tJRAJjLvTiS9FxD1bH+LGe654bbkTQProrv/alN+gR0pEgzqYVosE99pBaY7J5lkMjFiOoyMec0q1WrwKK3PPMf+RXf66MAvT746VvAjmdjO/cOjhnaJcjS5IeXraOu7zsAhVA2J7ooY9WVYem5p8Bje65Wz8yTawhxoOnNqOnYLoqmUaAjD8hJUFS475uFfsG2mAw1J5uJB0fCGkCSdmZP5DYDRCVqZm5rraxffxyGeU3PHHFJexsAQAcQ2c28NHsijAGZB4SHHGmQOh7+0sNhlMx5uFxHWYBS67EXh809I7atmuPQk2V8A5OhVbiSZWTeFTyylZrpJWP3XcLIs09ry1gRk7vIFlNQxSVA0/U1CPjrubR5L1PI49hYv6voedpA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR03MB5469.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(261022075727099003)(10067099003)(261102123227099003)(261021121427099003)(261026140227099003)(261021123027099003)(261026121527099003)(261028144727099003)(261022105027099003)(6133799003)(56012099006)(11063799006)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NmFPbE1oeE1jTWc5TStnVTQ3c0tiZ2VQY21RVTRFSFpFQnNKdWxBaFJpRWtL?=
 =?utf-8?B?SGZiMkh4cVJIVklDOTVvVTJXaDBURGkwb2FIa2c4OW9XSXp6ajk4WkZ0Wkpl?=
 =?utf-8?B?S2RBRnpwV0tmdE5OVyt2cVdrWVZTTFJJMzRXbTJ1WUYra0tTd2ZDUjBHYVdR?=
 =?utf-8?B?bGJ4K256K1FuNkwzZGRJdDJHeUs4NnhSNks2MThEZmpPWFVaRmNXSUd1Nzlr?=
 =?utf-8?B?ZDNVbjJVdld2dzE5NVhqVnJBZjl1K1VaQ1Q3Wm5tcjFmMmpSYi9oSjZ1eHRz?=
 =?utf-8?B?cUdsMFh4U2FQbVI0SkJ3TkhsOWZLckZ5akRpTFl2TEJiSkVyTHZSdW5JaEpu?=
 =?utf-8?B?NXBnWElEWUkrUHRhREg2Mnc0NzFmdUFUMGdlMUorcVdlZXdiMVpZaitKYXZS?=
 =?utf-8?B?Y094VVNac3J1aWlhYzFDZzhIRmVWS2prZUZHWkFZalJyWmFqbmhHNTg4YkdM?=
 =?utf-8?B?TkhrckdvYmZyRmhPZTBYeG5KTnNLSWd5WFU3bE5XcUdrT0c5VFVlSUFHNjNz?=
 =?utf-8?B?ME5MUTBQaGZ3Wk5mWHc5T1BqbFVRNkJsMGJId240RzJrZHRIKzVIOVFjcGJq?=
 =?utf-8?B?NUluRjNwb2MvNXMyY2pxbXpsVXhrejdra0pEVjRoQ0F5UG5JUlNUVFo1L25Q?=
 =?utf-8?B?Y3dEVy8yVVFxZHpuMWpnRW9IV3V0VWVld0poT2JGb2tPQWJ3Um14R3NMc1ZE?=
 =?utf-8?B?UlYybGlGT0JydkRRR3pSRENnQlNDUzJ3cXBYRWJRMkNZdnlLWUpzVGxvWk5Q?=
 =?utf-8?B?U1F1SGNlaDhDUDBtME1ndWhYMVlHNEtZWkZ5aGx1bEZEZDlYVG9pTGh0ZFVt?=
 =?utf-8?B?eFN0U09Oa1JjajFvbGZiVnNWdklKZHM0b1dQY21Icm9LdFFTWkRQekpncG1L?=
 =?utf-8?B?M1MwL3FSRVlsL1Zkd0VjUGJjaExxNmVZUkNQLy9UdU5lVHZ5NFV1WlJvaVl4?=
 =?utf-8?B?L1F4cFl2UHV2Z2NWVjhQMHVlakVpTmJjeVU5UGlXRFk1NE15NU4vUUhVV1Yv?=
 =?utf-8?B?dmt5NFc3R1Z2dWplM0xYRklFdUVoOXZPR0ZkUGNoT3M5NkJrUU4xOGNzUFda?=
 =?utf-8?B?d2E2WjhkTGRUUE8xa0FtWW1Wc0twUHhXa01CU0YzYVhiRXJTYVd2VWpETit0?=
 =?utf-8?B?NkZXS2sxemhTQTN6MTZyTmxIQnpOM3NVTEYvallyZGpRa200MzVMaGpoRlZ3?=
 =?utf-8?B?Zm9rV0l2M1JaaVFjSW5ENUxpR3Rrdll6SmVYNUVjWXFaY0VwZldpK21FNzhV?=
 =?utf-8?B?Ymtvb1Y4STZCUlc1ay9rMEVlQ2pGVEFWYnJnYzAzRUtXOGV2L1dGRGFmWWx2?=
 =?utf-8?B?U3E4TmJBVTRoR0tyU0VnYjFrSXBPMUZiYUg1MTBvNDMyTjRPWkI1dmZRblJj?=
 =?utf-8?B?bFhOY2Fja2lTL1VYVGVjWHFva2hvRlhSU2x4RW4vR3Q4dWlFNzJSL01uM3Jq?=
 =?utf-8?B?Z0U5U0pyclZBaE9ET3doTjk5VWo5OXh3RWZBbVIzaU0ySTJWYTNtVjloRWlu?=
 =?utf-8?B?SGgyTlltSU5EUk9acVlQNXRjNlVWbkN4R1ZKY2Mzc1BBNDJ6YVJLL1VFSGFr?=
 =?utf-8?B?dXJpSHVsTHJEZlAwc0huQzRqRWtVbVI3ZmlzSWVNeTd1NWw0MWl6b0c5Qjg5?=
 =?utf-8?B?WTB4eEVkU3ZJL3owaU9VOWJtekxDT1pueFhENyt4UVRkVGorRnduVUtqL25T?=
 =?utf-8?B?eWt6VVZiM3IrakFVUkdiTHRKMVlOQSt5OGE2VzZnczNsQ3B4U1Bua0hhT3ZQ?=
 =?utf-8?B?QW16VHBaeDM3M0IrUTJtcklENUNyZEpQRUhtRWF1Y01sTEswZkNYNktyczlF?=
 =?utf-8?B?enhzbThiTnVnS3JqbEl1RE5VTVpzWXRpRTJPMDlMQng4SzZoYmRLcTNqM2R2?=
 =?utf-8?B?cklUelg4WlE3Ti9TZUJUK0ovNitVOXBqVTdDS21zd2NwRHNQY1VrYk1RL0o5?=
 =?utf-8?B?ZndBN3V1MDdockNNV2FmNCtoNGVkWjBGRmJlNWdVS2hoYWwzTllXK21qdTdW?=
 =?utf-8?B?cE9KbnlFNDkzUmJCMmZaR09jeUhsMEJXY1B2UFZGT1AvVTBkNEdSMjdaUFAx?=
 =?utf-8?B?c0pLQnh4UWhXa3NjaVBGZnZKbGFzdVdObjNVZnIrbW5IUEd1OWZkNWZBcGJX?=
 =?utf-8?B?UEs0cUVjV0hxeUlqVkVnb2ZNOHZJbko4bnZpN2c1Zm1KVmtQTk50VWt0d0Er?=
 =?utf-8?B?aThKVy94WDI0bXdqRStVdWF6anBrWG8rS0RqNW5VT1hUQ29ISTFHdC9KcmtF?=
 =?utf-8?B?d2tVZTY4Tys3SVhYa1Z5YjJVb1BCRWZuSVdKWEd0V05vMG9iZHBiQzBQeUxH?=
 =?utf-8?B?UkxGek5nK3ZqVWN5OE4vUnptRmlsSWM0dytUamc1K1VrWEU0NVN2QT09?=
X-Exchange-RoutingPolicyChecked: SKegnwJF1HAN2iWpk8eXpXmbmf2psn2avQZVgB1IBd3IPzQHBQwE0QSh+oJPKamR8mLGG6Od6SWYpNS9BvmyN7laTEFdcpGfwSEpJ1IACgcQw3somIcK6jUqoebfjwCTnmdtIM4+xbrX8EiC4nKzaAj87QDSl/kKcRIDWhQ5lfkKqf4HfapLFutszTJjzkvhOTK0pk1w6sLiQ1Wj9bV1+YQ3kqLiFKyyMl9QzKLbrmBD7YoIQ4mvlH0IpZYo6b9Pb9VPCIWyq+U5kJPF6uJ4SCMzwiof6nibTy9AmD6SpIApWBsxcB3GktGCEk/qOvpjUnE2aBOFCzlV1y5IGumilw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 914a207f-2190-4691-251f-08df5d05dabc
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:53:04.3097 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LUhGx2CpF19+X6M/IXIAa1fZOWhvoehaLkqe6Krw8wXXoKBI+MaiUjiFOh0KD35JQ9TfjkTnpERKEMPPm841kA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR03MB4953
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MSBTYWx0ZWRfX9qeA7dXPH7SQ
 waqyCvitjsBXHbkSGtUCEJnRRfWoJwL6n5mPAk5JAsbcHOSdNeYjAfqvCiF3Po+eq8bWMMWCJgC
 E00dnfJFPsFSjjJ6+vQKQZ1n9UcbdbjbrCfKhZpavRoL/JmjadWOiPKYWm4CL3SruJ9lw+nbxCI
 tdyk8QVxW6T37L5tVl8NOu2zNiIHr09DRKuMXmeR8XKmy/5i98scsaM5iQVGtLakstDEOSv8iOl
 lAjDFzznxtbgICWeCZ8z+mUZj8c+HKZfTNTxNDyj5khP/4t09lXZZYDjUxHxYLOazyOWdxUufZy
 y9b0hp5OxLA9TJOinJGuEURK9v2pIDmXwU5bksFVS/zZzmkKvmOUgOf750tEjRcUrbOq2AIcPIl
 kHG/uuhiLCyonYnCGgKsymlRflGUahQmi8B9RMTrRhvMsWoGUT560v3bPJEr2FpSy9B4n1Gdoyi
 6IAwu24ervbrbD+RLEw==
X-Proofpoint-ORIG-GUID: 6R9NtNHPxbyUvsH0sbaN1K3GWweD0XMo
X-Authority-Analysis: v=2.4 cv=Yv6a1IYX c=1 sm=1 tr=0 ts=6b252cc6 cx=c_pps
 a=6O9SViV89A8ZJb2Gg0v8VA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ugNRTJOwpmtT476g4l8T:22
 a=gAnH3GRIAAAA:8 a=IpJZQVW2AAAA:8 a=86rOyMlyDS3pE_nUteQA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-GUID: 6R9NtNHPxbyUvsH0sbaN1K3GWweD0XMo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MSBTYWx0ZWRfX6UWKqd/pibMX
 wbU0xHCyLs74NyhFCHvRwXIv/4tFivVYwOC9WtFqHnXDk/Mj57g4P7QxJT87a61K/7ds7iVTs2d
 Fti7eMS5S35lLsvFeCbqvZW3hodgoNHmeK//4EF65sTwU233qHAK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0
 phishscore=0 spamscore=0 clxscore=1015 priorityscore=1501 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180051
X-Mailman-Approved-At: Fri, 18 Dec 2026 13:27:52 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 10:32:55 +0100, Julien Stephan wrote:
> Le mer. 16 déc. 2026 à 15:50, Nuno Sá <nuno.sa@analog.com> a écrit :
> >
> > On Wed, 16 Dec 2026 15:41:30 +0100, Julien Stephan wrote:
> > > clk_get_rate() returns either a rate in Hz or a negative error code
> > > encoded in an ulong. "clk dump" prints the value with %lu, so an error
> > > shows up as a huge bogus rate.
> > >
> > > This happens for instance with orphan clocks, i.e. clocks whose parent
> > > has no provider, clk_get_parent_rate() returns -ENODEV, displayed as:
> > >
> > >   18446744073709551597         0        |-- <clk-name>
> > >
> > > Use IS_ERR_VALUE() to detect errors and print them as signed integers
> > > instead:
> > >
> > >   -19                  0        |-- <clk-name>
> > >
> > > Signed-off-by: Julien Stephan <jstephan@baylibre.com>
> > > ---
> > >  cmd/clk.c | 6 +++++-
> > >  1 file changed, 5 insertions(+), 1 deletion(-)
> > >
> > > diff --git a/cmd/clk.c b/cmd/clk.c
> > > index 43be9294676..01be9e26b4a 100644
> > > --- a/cmd/clk.c
> > > +++ b/cmd/clk.c
> > > @@ -9,6 +9,7 @@
> > >  #include <dm/device.h>
> > >  #include <dm/root.h>
> > >  #include <linux/clk-provider.h>
> > > +#include <linux/err.h>
> > >
> > >  static void show_clks(struct udevice *dev, int depth, int last_flag)
> > >  {
> > > @@ -25,7 +26,10 @@ static void show_clks(struct udevice *dev, int depth, int last_flag)
> > >               depth++;
> > >               rate = clk_get_rate(clkp);
> > >
> > > -             printf(" %-12lu  %8d        ", rate, clkp->enable_count);
> > > +             if (IS_ERR_VALUE(rate))
> > > +                     printf(" %-12ld  %8d        ", (long)rate, clkp->enable_count);
> > > +             else
> > > +                     printf(" %-12lu  %8d        ", rate, clkp->enable_count);
> >
> > IMHO, printing the error code is still odd. I would do it as linux and have it
> > as 0. So:
> >
> > rate = clk_get_rate(clkp);
> > if (IS_ERR_VALUE(rate))
> >         rate = 0;
> >
> > printf(...);
> >
> > - Nuno Sá
>
> Hi Nuno,
>
> Indeed, I was hesitating between 0 and the error code. IMHO, since clk
> dump is mainly used for clock debugging, keeping the error code seems
> more useful.

I think your own commit message makes my point a bit. orphan clocks will
get you -ENODEV and that does not look useful at all to me to be on the
log.

> I can send a v2 switching to 0 if preferred. I'll wait a few days to
> gather more feedback before sending v2.

ack

- Nuno Sá

>
> Cheers
> Julien
>
> >
> > >
> > >               for (i = depth; i >= 0; i--) {
> > >                       is_last = (last_flag >> i) & 1;
> > >
> > > --
> > > 2.56.1
> >

