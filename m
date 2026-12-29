Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C8F606A330
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 10:27:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=1Mu1b/h2;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=UIzCTTOh;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=AkzRt+W1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A92AD80BF1;
	Tue, 29 Dec 2026 10:27:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id upL8IOprpWzE; Tue, 29 Dec 2026 10:27:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 05E9580BE8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798540040;
	b=ZtZzins34wBCROR7541RSUakRSjqawrhFkVrVdVE3fye3OzFAOR+Djagr4PwMpcIwoVp
	 xxL8mwZMUWtxX8ApIUA0r9h1FvTL7cjR0ta5+94nO6K4TQzxbIFOsx4CDJDMC9usxdDkY
	 ca9NDWd66HYaUUo3gaZkU5bZlgXO9s7zJ8m014DWBBM3Dgy/3Tuelx51rYz9YkKSL6D3A
	 igf/cs2zjlYNVwakNU/77nYWBAtHmaaF6Ptc8Kc/Ko6Nv8OoNIQ07ds9JHcGn52XcoJXR
	 pKe99jH7HHYVzdjxpfihElehaoPnjeRpnuwcbvvHlr7w/B4OaX51xMzTfLgRfBOIt4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798540040;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=5KrFV1z6g9YMvv8YBH8afadnkMxJswMwhshODAowGiM=;
	b=Nv2rym3aSRo1h03VHcBB90mEENUpugzGoziHeuJioqm/rKlxjrh7Jb9XjGujX49yQCKd
	 JxR5/m9cZREBh38nEYLqQ5O3Kh47JhVpXf1DTLJ0j85yRkP5pR81QLS3NFzUjdF6FkUIi
	 OiSZuGnnvv7FRXoykUk+ACkyaFqNp6HPb13VuORpw/4PjodWE5G8+G5zUGgV/uzpalAiK
	 aIc8p824mVukEJtuvMyhWAcew0ntSJym45QJN1NUPQIuO1VYLvBGVFRNup0PtQpEmUgKd
	 0E9Gd7joz81vQ64+Q77c1SS7oQ8yWfFm4eg9zmATqtjTBwXQ2/nPtyqN4cNCrssvWlA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=UIzCTTOh;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=AkzRt+W1;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798540040;
	bh=5KrFV1z6g9YMvv8YBH8afadnkMxJswMwhshODAowGiM=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=1Mu1b/h2BFXhIfrl6s3ebLNDwD0jor1fqXHHUR1N8dSoLva1nvRNkJHCri7DYwsJE
	 M5E5ldVTb7lxsSjy71jUltI9nByPZ9Ah8pBFe83IGHtqNLY8p+25IRmNTbNUR3B2VA
	 oNrIE2SNejIvPbp1mR1VHABZzFwN9ZrBAEglvXiA6V+AY9MRNDGd5J6qLB3aT851+J
	 4mni/x6sThWUczJH9TSdgwfKVNq4IVwMenACxLd/9JMcaOlgVMupl4waexFOmpe83B
	 1ijtwEgOuRZBBKEPo6ixux5V9AihRB1n/GzYYSwNS+gfyezN2YjNyDj8oCO0Z0WoC3
	 eV4wUYZdWqIjA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 05E9580BE8;
	Tue, 29 Dec 2026 10:27:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C3CD8A0F
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 10:27:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B4D2C80BE8
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 10:27:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8Yq92bcVX_jH for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 10:27:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org F058480BE6
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.154.28
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.154.28;
 helo=mx0b-0002e601.pphosted.com; envelope-from=a-garg7@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=UIzCTTOh; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=AkzRt+W1
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com
 [148.163.154.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F058480BE6
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 10:27:13 +0000 (UTC)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
 by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BT4kfX2014766; Tue, 29 Dec 2026 04:27:12 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=5KrFV1z6g9YMvv8YBH8afadnkMxJswMwhshODAowG
 iM=; b=UIzCTTOhJO9o+Id916M6TEN1fWMd+nI+okGKMYQAHQnx/Xj3tKU4MsfwL
 cwUM+Gc5VGU/OXlI/PkX2AsZPV8MMNrnQTf/YQfzx/q9zPL/sMjbHEN2MhDVtwWj
 OkVNQFKeuzaqNcaVyV/+TKtFR57XBxJ94q9BhcFvxTt7hKByYWcO0NX5zalpbVfR
 wfAyHSYagbTpeYK+ThkRgZPD9MLbmVflgGu1A3OXX7JT0BF/p/4AhJYKYyrq4k5M
 c4bexF2f1JSpOLkZvn/BX4ENcBtW0eaUzhBn22daUgjwOrFvVfpLgZii6+gS70yw
 o0Xa93AFJvh72oUweqRU6mytxEeKw==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11013015.outbound.protection.outlook.com
 [40.107.201.15])
 by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jv64khgmr-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 29 Dec 2026 04:27:12 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5KrFV1z6g9YMvv8YBH8afadnkMxJswMwhshODAowGiM=;
 b=AkzRt+W1ySnu1kdI+Mb4OdV9jDldIMmTmeJ0osuRz19MJVEStm9s6dlA3J/6Tk2J2+RnLm+F1f+mHpqITPfHLKTDVnl8KAP+WM4J2ZSAQumFi1K57cpphZpBbtNrCUIdHrccE329egzd5S3FH0nNZtcQNUPwQD7gwhjzmv5ptOI=
Received: from BN9PR03CA0782.namprd03.prod.outlook.com (2603:10b6:408:13f::7)
 by CO1PR10MB4756.namprd10.prod.outlook.com (2603:10b6:303:9b::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Tue, 29 Dec
 2026 10:27:09 +0000
Received: from BN2PEPF0000A88E.namprd04.prod.outlook.com
 (2603:10b6:408:13f:cafe::91) by BN9PR03CA0782.outlook.office365.com
 (2603:10b6:408:13f::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend Transport; Tue, 29
 Dec 2026 10:27:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 BN2PEPF0000A88E.mail.protection.outlook.com (10.167.248.180) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Tue, 29 Dec 2026 10:27:07 +0000
Received: from DFLE211.ent.ti.com (10.64.6.69) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 29 Dec
 2026 04:26:29 -0600
Received: from DFLE203.ent.ti.com (10.64.6.61) by DFLE211.ent.ti.com
 (10.64.6.69) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 29 Dec
 2026 04:26:29 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE203.ent.ti.com
 (10.64.6.61) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 29 Dec 2026 04:26:29 -0600
Received: from [10.24.68.129] (a0507033-hp.dhcp.ti.com [10.24.68.129])
 by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BTAQRpW3703705;
 Tue, 29 Dec 2026 04:26:27 -0600
Message-ID: <5322e380-cdcf-40b4-8379-e76ccfe835d3@ti.com>
Date: Tue, 29 Dec 2026 15:56:26 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] spl: spl_ram: avoid repeated calls to spl_boot_device
To: Anshul Dalal <anshul@vominov.com>, <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>
References: <20261229-minor_fix_spl_boot_device-v1-1-df32813f51a2@vominov.com>
Content-Language: en-GB
From: Aksh Garg <a-garg7@ti.com>
In-Reply-To: <20261229-minor_fix_spl_boot_device-v1-1-df32813f51a2@vominov.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A88E:EE_|CO1PR10MB4756:EE_
X-MS-Office365-Filtering-Correlation-Id: 3f5c0097-f5d1-4070-d6c2-08df65964a35
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|261223233116899003|22082099003|18002099003|10067099003|261022113327099003|261022115727099003|261022075727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info: zuNCOhH19xQ7l3jteHj6XlZrm2httBkdD8ctUhwOC8k6hQs+oT4bwM0zF98PimylwCR5D/x5gW+6m/0jchffMNJVML9JWxVSy8VpjoXgIGVNUR1DEO+k3lDrVUkMI7Q996Qc+6+Bv8/Oxtdu/fCg/fVB1lb3a3xuJCyn4twOqJFVtCn/K89gg/phzpXaApSQqtq6rf/bDiOifUNdv9OoFKh3glJ+HuoabVgDe0hw9SQwzqqEf1W0AypBWyTIBTDCqib+uWN9r1hONAhXzsgyivhV7OLWtZjI9P3hH13RseV4MbDnon7BMGW14HeRKTw6FsX8PWIj2NLAUI1uacGji1J2W6C/KInghS9uBGdSdg371bJDynPBFwuwDCyuY9pA1JvLOkdPuOM706KHZEovqP3NoMtTys+rqa+fRQsKdlKfymUltwpMFAvQlsBO40wyyNWqFtCawtXYoGm6FSglL1tINFef5KnUrv4RZdZ/I+iShC6jAon6chXjta5ay6Pkcg6tHWl0WxE4vymXClZkQrjvOufo5Tl6345WuWN/CBs6XOdQcMWYmSzmS1W0ucyB67mANybvHCreDBguc1LNBfpxqKg3EbZ+7OcXZ4eojZwmegq6kUJn71bRmSbb5thX3tW1TnmuQcb210sd1bV0MKHny0qon/3CU8vEZT57+2MH9jJ4Gp/Z/x9TPQ6OEY/QyUoCDk2BzjQMAuMNqVIrLw==
X-Forefront-Antispam-Report: CIP:198.47.21.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet200.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(261223233116899003)(22082099003)(18002099003)(10067099003)(261022113327099003)(261022115727099003)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: DzqloMvYk6oRvBDZOWGVZsivW28BOg3HhdvNsejiaPjwLqFiQTUcJffOgWUxcqLt3/pM9PcLD8nvtTu/paX3U65ZnMyCwCRlQRsNhC7WmtmlLsqRj73e8wT35fajR+mBShNMOPSBqP8/hjuuqcqf4QKlyRI5m+BCJ38neHspO135It54GoYFggsJEBrz8Oi4D5jz0E2TteWSHVLjEnsb6JFuS/dDo71X67p3SyA+IQpWpiwBms21+QwSdmgSSw2ze3m7BCKFp6mvZZj8Yw++lnEecWtA4w9+GxfNArLTI119U7u6FXSj240zPnYDqt+HF2eVrAM+MZoqM6vQ611yd+EF8SRgZ2+8rMHinFb/1eVU4vCh7Mn4+3UZ6WJGIWVg0ExWW7t6KfaYr+cg6HJoA/zlXuFcF1QQDwfeSbZaOVVByS/hPbrPgy5hd5dAKU8C
X-Exchange-RoutingPolicyChecked: V9qzD8yCd5G/Q+CFoQIP0j6xsxxkitgUm8xm62PMcgUT28twLUdpy8vr3uwSBQBF5rzMmnS161uZXb5T3phUIRsYjOo2lolhegDcd05nSQ+a2oNxATBzjnnS5cRfOttoJxplGj7a5x0PcqpAhISwijN/hvm1lT9vywQZZknlKdImgEggnwAEHIvStxNTbN7mWMDg+Ou1hDcgdVT7MiF0ZmRZ+/EjDwBtHhUjjvf7bZLISshQK6gk1jQ7jA5a711toB5kuFt56RtjWFWQ5WqLHLWagYRGv+JALsH+bNuACFXN9jHdrkX5GHbFI7j4KJDAoB03jsw6PZQJ+pnuiPhieQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 10:27:07.3346 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f5c0097-f5d1-4070-d6c2-08df65964a35
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.194];
 Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A88E.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR10MB4756
X-Proofpoint-ORIG-GUID: 7LaXVsNg5LtOtuYpQLeXwmh7VaofOvLW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0MSBTYWx0ZWRfX+j84MIZZ+tvC
 OZZxbnO4whLSHeA1si4PQAavVN0PYbbs1chIacc1c0JYp5XR5PJENr/sn0HYKNLd+HUq28dzqai
 izFh24jFVeEmABmEBz4Wj5w+FE8B9BBjAJVMciRaBjZOM3U5WXem/KduNsDRWFXHP/PsCD9YnJG
 Z5+am9fZJReDtb9Krzk8Xhqq1s5vCOm8s5Q0Hl/LPviGe1w4UNCVGBG46VIzqsJE9jRj96jQqOb
 IzVh6IOX2WwpFuVdvYPNbEH+h/nM4jwwqwMYrS5l9Q4L3lWSQ3j4ynZfbvtVMunrQshkf1e1UAY
 hujKd3EKi9JCLx88lerMBq0I9aNqdjoVFLFju60ROyyI8Q5TwmUuy2n0r60AAQ+QSNbrJpnBj1I
 rM+oYxQzrU/SZ3CQhl+IgMEhgo7BnGbejivknM6IkbODS1QR9t0xkRQYr93v0TMV6wLbcxyPihg
 OlgJZyOI+5jJQGbXAaw==
X-Proofpoint-GUID: 7LaXVsNg5LtOtuYpQLeXwmh7VaofOvLW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0MSBTYWx0ZWRfX5qjUNe74sWMK
 Oikl/3iBf3aaaXzFiEXWoW2sI0vF5Ozb0xEJ4yvGSDzk80rAH89o1KybZu0GCCS2MJW3xCjehro
 kMUOGGMDxCYSPQav1DUB588Sm4f4+fs=
X-Authority-Analysis: v=2.4 cv=HrbjiETS c=1 sm=1 tr=0 ts=6b338b00 cx=c_pps
 a=ar5COM9M0msGq9wDbiNjNQ==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=2hac5TFQAAAA:8 a=jzTZZr6gJRTM06EefZYA:9
 a=QEXdDO2ut3YA:10 a=tCVMktztKd9I568dn6Ha:22
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12009
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 bulkscore=0
 spamscore=0 impostorscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290041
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
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 29/12/26 15:27, Anshul Dalal wrote:
> The boot device already gets stored in bootdev as part of spl_load.
> Therefore we should just reuse the value instead of calling
> spl_boot_device multiple times.
> 
> Signed-off-by: Anshul Dalal <anshul@vominov.com>
> ---
> There's another similar reference in spl_ram_load_read which I couldn't
> easily get rid of. Let me know if anybody has any ideas.
> 
> Aksh, feel free to incoprorate this as part of your v2 if you're
> refactoring the same area.

Hi Anshul,

I will be removing this complete ifdef instance as a part of v2 series
of DFU over PCI.

Regards,
Aksh Garg

> ---
>   common/spl/spl_ram.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/common/spl/spl_ram.c b/common/spl/spl_ram.c
> index 0c501cf02f2..15514be98fa 100644
> --- a/common/spl/spl_ram.c
> +++ b/common/spl/spl_ram.c
> @@ -54,7 +54,7 @@ static int spl_ram_load_image(struct spl_image_info *spl_image,
>   				      CONFIG_SPL_LOAD_FIT_ADDRESS);
>   
>   #ifdef CONFIG_SPL_PCI_DFU
> -		if (spl_boot_device() == BOOT_DEVICE_PCIE)
> +		if (bootdev->boot_device == BOOT_DEVICE_PCIE)
>   			addr = CONFIG_SPL_PCI_DFU_SPL_LOAD_FIT_ADDRESS;
>   #endif
>   	}
> 
> ---
> base-commit: af98660d5964864feb70e7a7b5d963725e11c1fd
> change-id: 20261229-minor_fix_spl_boot_device-198d3ecebad5
> 
> Best regards,
> --
> Regards,
> 
> Anshul Dalal
> Vominov Systems

