Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85994606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 18:00:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wncACGh+;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=momX+4Tl;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=S9Y8eUCW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5B6CA40D90;
	Fri,  4 Dec 2026 18:00:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aEStpEPTOy-T; Fri,  4 Dec 2026 18:00:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8E7FA40AF7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796407251;
	b=LIYoLMAEEhzjU8ORWdLT+j7ypxHIJvu8taGHczKA5RNVi83ZcjFgYVESOwG1MI6Hd/ql
	 2Ml34xtK0BCAMa/mPJNjoVS/jNwhxt5hNdqfjV9njYRb/YLV0u9MpOyIsCm46JzrzRDOs
	 5iXOvWCCALl/IBU7OnswbzmFHvwSZuArQFoie0UUa0GlU0/JK6c00GHhXeU+t0ZLGUEDi
	 Y1k6HURCgvfsUyFQJRXle/gjmRr7kCL9tIa6hZhn6ReaCVgp4H+d4HxPvksIfCZFM+uAq
	 sSTM6DWN+YkNFUkStIVthTdXxK4ixMTf3XzUOk7lIu8J32s1QQ0slOEfPZWDbrRGLkw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796407251;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:CC:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=s1xCvzUTwZQKUCGKV1TNwp9hJUQrFQDifAF0TJAd/Ic=;
	b=jsWy5UVMFxtbRO7liyLjO62vBOJofRDHRdchRVdHQ6WTxLt3oYsNAjUXUMDeUiaHoD77
	 WK93+2wpE9wukvI009kHsh3WkMrt1tzxFWIJEKLuOrcOdvbDMsocHMrvaAuWGShV7UgjK
	 jrmilUpGxbd6BqUi1yXcAogEcQvmjOh99X3MIBlMPM9uMAO8tCOGTBZwkfFsEMzz/knjn
	 BSaZsunO953pbW8ZViPYPCxVk2b7v1/2RotSGYy+V//CyayeurMG9pw5kFmQcGsXqRJwu
	 zZMOHvGere9d7U/CrR6A5Ttc/gHeYhOM6x/Gfy5/fSbDmLaQ4wBli9Hc5nLIOF1w/mg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796407251;
	bh=s1xCvzUTwZQKUCGKV1TNwp9hJUQrFQDifAF0TJAd/Ic=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wncACGh+wcuhWfIk9Hj3b1VBjXpghffmk+PA8xBPJrsuiwdML0G/e1ZxCp6LBPykZ
	 05brZXvNnMIvhQhBZ2FBpb5VsEGpWMdW9oEG64ibW5354FyHgjcwA3pp7rcvVJn7r4
	 B8Rbx9Ug7cMwQ94T1F/MXvlgq7ZKh3I58T1zYz1pY8gK+7T9AmJ4GAjXtKzkIuGf+n
	 UEJekgU7DzipRvtvgYd0ek8JSzYQd4VB+afP2SsOyAnL3fwAJtBTyqGNVAnDfn/4W+
	 /Vh0PJrOGtE7L7lXPjsYlnkcZQcdLSOT6dGE65tuX5KoZ3zSzDBCGKusGKFARJBFmF
	 hGmw65TJjYroQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8E7FA40AF7;
	Fri,  4 Dec 2026 18:00:51 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1E3139BA
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:00:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1BE7861031
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:00:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BiWJaKvjy8Zi for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 18:00:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0AFA061030
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.150.75
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.150.75;
 helo=mx0a-0002e601.pphosted.com; envelope-from=jm@ti.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=momX+4Tl; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=S9Y8eUCW
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0AFA061030
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:00:47 +0000 (UTC)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
 by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B4ERmZN591890;
 Fri, 4 Dec 2026 12:00:41 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=s1xCvzUTwZQKUCGKV1TNwp9hJUQrFQDifAF0TJAd/
 Ic=; b=momX+4TlxBvutk8QcNC/9Mf3xa8o2xTxzFPYOoP7Qy7XMEhB68bx5sNxx
 23bPFeRUA4dLIRiblYHcejbqjKwWBnKfQpvq9UpKDVOHvYTqSO+W3Pq8wywKP6D4
 ThjwAvgPBsm2tEmAXhcXpxW1Y8b1OmQcOZXshEjRxx5zzyyGKIxTWKiBxgN46ROR
 tcoA0goPlAaffRpnQ8YBps0g7dfeCYACEa0/I2p9gPn8g1n14lUqGshSBzyTg7ff
 2/riUVoz1/TXIl0Op7drzEfPj6gTny14ahHSrYqbHwT8i484c/kl8eWzRLwACJSg
 +gw4pwxNyyQVdGRwDH1V/wk4To5eA==
Received: from cy7pr03cu001.outbound.protection.outlook.com
 (mail-westcentralusazon11010043.outbound.protection.outlook.com
 [40.93.198.43])
 by m0380145.ppops.net (PPS) with ESMTPS id 4jbq9tuwe0-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 04 Dec 2026 12:00:41 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=s1xCvzUTwZQKUCGKV1TNwp9hJUQrFQDifAF0TJAd/Ic=;
 b=S9Y8eUCW2JaCDifTWAUzuJgOtBm4tyHz0rlkawV02wstKufEEkEIMh183m8ri+4FCcybgqfCWoTMm2DsSjxOBprXgEkrRqk6ICCyBW/ja2Z+LoAm5BO1lPPq0OiiBGmg2BSlcJWv3o6lqygfBlEhaRw3+Cn4quAxM85dnarJqy0=
Received: from BN9PR03CA0292.namprd03.prod.outlook.com (2603:10b6:408:f5::27)
 by IA1PR10MB6853.namprd10.prod.outlook.com (2603:10b6:208:426::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 18:00:18 +0000
Received: from BN3PEPF0000B373.namprd21.prod.outlook.com
 (2603:10b6:408:f5:cafe::c) by BN9PR03CA0292.outlook.office365.com
 (2603:10b6:408:f5::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 18:00:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 BN3PEPF0000B373.mail.protection.outlook.com (10.167.243.170) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Fri, 4 Dec 2026 18:00:14 +0000
Received: from DLEE212.ent.ti.com (157.170.170.114) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 4 Dec
 2026 11:59:40 -0600
Received: from DLEE209.ent.ti.com (157.170.170.98) by DLEE212.ent.ti.com
 (157.170.170.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 4 Dec
 2026 11:59:40 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE209.ent.ti.com
 (157.170.170.98) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 4 Dec 2026 11:59:40 -0600
Received: from [10.249.65.172] ([10.249.65.172])
 by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B4HxdFg1987075;
 Fri, 4 Dec 2026 11:59:40 -0600
Message-ID: <3bb438cd-3111-4c54-b8c0-a6026443064b@ti.com>
Date: Fri, 4 Dec 2026 11:59:39 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/7] arm: dts: am43xx: Switch to OF_UPSTREAM
To: "Julien Panis (TI)" <jpanis@baylibre.com>,
 <u-boot@lists.u-boot-project.org>
CC: "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>, Tom Rini
 <trini@konsulko.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 "Andrew F. Davis" <afd@ti.com>, Peng Fan <peng.fan@nxp.com>, Marek Vasut
 <marek.vasut+usb@mailbox.org>, Nikita Kiryanov <nikita@compulab.co.il>
References: <20261125-v2026-10-next-topic-am45-ofupstream-am4-of-upstream-v3-0-7f5c72c1116b@baylibre.com>
Content-Language: en-US
From: "Mendez, Judith" <jm@ti.com>
In-Reply-To: <20261125-v2026-10-next-topic-am45-ofupstream-am4-of-upstream-v3-0-7f5c72c1116b@baylibre.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF0000B373:EE_|IA1PR10MB6853:EE_
X-MS-Office365-Filtering-Correlation-Id: 74f848e6-2601-4149-2e1f-08df523072cc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|1800799024|82310400026|23010399003|261026121527099003|10067099003|56012099006|261022105027099003|261022075727099003|261028144727099003|261026140227099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: 9azlGkqTb+Wj6zveJ5husv+0HswdrOP/Yrg1ien/lkusCFTml7LfOcazah/JlJBNxQ47UXVC23MEi1B5CzV9yDwQ4S3+oCxs64YrGp6Jr+kzFetFR2RPF38sSgGR+w3g6QHwqRerAIkBLCrsxhpFgG8psd5Ut9GFEOC6y3IIGFX6umQ1i8qQ2ciFT9vIu4c3KNeTugJhuhEehMyubOIPNcV3wl6ypI9YwCTDyFa0DYpEWkLoFTV3op294L4vaf4eZUUYJoddQPpYRPh8hYoTG2JAQz54tW0QxArGLxLM0BZi9T1I+m3NUpPlhSNdZpQJqkF8O8YfeRnwvRsEFjL4hAqEfHQhlnIekA9E7ITno8lnQdn2CBnY7vchSnsZd+YwZF5Q0eRhQPZLtHghzOIqfXSCSWxMtU3gEFtj014SSWR9V1RpT03QKfoCmb/eDc8GkKP0NKfqJhtXzvx7JA7WCcB2XH6kLNoNXN75pgdSXhDLf7yl/SsS5PtEkqGs1QgZ0FnOFn9jD6lglkNS7vdHkcUB2Ti17m9SudINOB/C0At119AGNoD9iNAo2euHPuZEG5smwk1H99JSbhnmFubehpmqFgvW0bmNcdrKwZTe5FiiZhWPJMGU0eQVfZROqagA3i2RwiYOKbzEjwRXE4rRSQbKFSZ7YKaTMmAI7Nn69PTH71eVPWKnthEVH6uRbAkOjiQDFDSJ+0sE+ODyqJKxjQ==
X-Forefront-Antispam-Report: CIP:198.47.23.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:lewvzet200.ext.ti.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(1800799024)(82310400026)(23010399003)(261026121527099003)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: vMpt2sP9lupJySkycQXYIcJ5T/Tfri6svnPOZWkZrwLG1P0O71/LMmHariFn6SajNqHi7rOwOmAVvdkCGQ53vatEgdquHy77ifZ6yAoQok9Dg6ILkSQ+28Y17ot9KhweWpBRE2vRwkm90Pdmb4nK2ZA43bsVIXJeNdHeimZUOyuqj1mx985LGor9MuFXml9ctpDsEM8C591sE+W0s15guoIP+4gTNjqUChqsKp+msujE7wNGldoATlvTR60P8dWBDXNmgCfh20KYetIJ9iBrhXfaP9MuWuTPYuUaKfFBPojPnRZBFiqG9s0xKzJIll1aN4uFbJb3cZZcSMIWik5XXvnsa2KZy7ukVam0qXZnyN/iGXhRzh7kq6oM8u02/nY/RlP/BpooztH5k1DPu3b32Ab++EuwzNIPr2ovxncji9kCDiVRagjqF28j+A/lnjis
X-Exchange-RoutingPolicyChecked: brVvUmeJeaexDlUZJJrim5p0Z9cz55Wu6Hi8/Ids60qyTDRAZi6Jjvk9/bYRmm50SqrCUGF0qF1fgsvfbWcYgETvCOo2c2G1Lka14m8XMt030s6Bf0HcGuI6/f5OgWxZtYi7iA/QZYNcnFuDETLvDCKigrmw9Iu87T7Q2yHABB7Ne815JtZiKNQ7ShKMDgvV3N+gp+JXZCvW+1mbATOHl2FFHCNEjlaKDYS0QgTRDNUM4GWign7F+XjeJU6XrOdubE+r0WK43kOXYE3bWJVlcv7+WITSUKLPRPVy8mxla5y2on+OqSHaIkf2G1WdyjihEdWWo+de06BeZoIEHX7SEQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 18:00:14.6612 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 74f848e6-2601-4149-2e1f-08df523072cc
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.23.194];
 Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF0000B373.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6853
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3MSBTYWx0ZWRfXwvUV9eSxZ3+7
 zJCTu3AhWrNFrp+xC1ZX9ofaJjcZN20Soqdy6wpP3YGWyesKnKFNso6k6NMYFg3i4mGvqwI2/GT
 26VEE2N0V2c18RMhu08fVrSQ1Aa17Js=
X-Proofpoint-ORIG-GUID: W4343ZfjcGj7CaffcZ9iclnLahFELKiF
X-Proofpoint-GUID: W4343ZfjcGj7CaffcZ9iclnLahFELKiF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3MSBTYWx0ZWRfXwuFniChdkxMh
 +0TT+6AGeIrdPm5i6tpRLDD51E/76HBVP6MQzlagw5xkArYySSztNeoIJeXu/8rpNJq7Ikq0SCW
 VmAVw25/oxhruvZyVpmC0rN9pvmy2cF8TmcPs+lpPSnmBZAgYZ30KAH2trJLqYVbCR1ze8Gabzw
 jXSzrL9cthV1r8dL/F5BgLtKNdjszjanC7OHBD2ubhtGV0yPEJlc/G+DlJ0MVLhOaDHOb5HywQi
 0giN5ualLzg6Rn8wf3NeKF/quc7WgopKUDQOto8sC9oext0sETk1pSdkKEDihhc7r8b9eAl8m13
 BLKm+ILpP0pRDQoctQJZp3oeiyKzh7BdO0c35FqZrjiZCj1gL04U+0cW4g0IuuyiLoU8Tk1OvK3
 SYsUoGQPXPEQjnnDS5xgrxx0uzYzGV1o6hfx1vl6NEyGts1aQD9Kwv1JquHxsyUppymhRtd8TRg
 S5yOPHaIYpZCZXHfLKw==
X-Authority-Analysis: v=2.4 cv=OqraWC/t c=1 sm=1 tr=0 ts=6b12ffc9 cx=c_pps
 a=CcIcsZDwO3wB2ho3dvPJ0Q==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8
 a=jlZ1fTAUeKTB7zY7VgIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 clxscore=1015 spamscore=0 phishscore=0 impostorscore=0 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040071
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julien,

Thanks for the patches.

On 11/25/2026 5:30 AM, Julien Panis (TI) wrote:
> Hi,
> 
> this series does the final changes to switch on OF_UPSTREAM on am43xx.
> Mainly it adds some -u-boot.dtsi files to define tick-timer and other
> necessary pieces. It changes the defconfigs and removes the old
> devicetrees.
> 
> This series does not have any dependencies that are not merged.
> 
> It was tested on am437x industrial EVM with mmc. Help testing is
> appreciated.
> 
Was able to test on AM437 EVM and AM437 SK boards. Both boot fine
with series on main branch.

Tested-by: Judith Mendez <jm@ti.com>

~ Judith

