Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC7B606A32D
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 11:07:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=geJTLXSO;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=ZMrqZOMY;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=TCqzhCor
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8654960621;
	Fri,  4 Dec 2026 11:07:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o5mq7X4iC-l2; Fri,  4 Dec 2026 11:07:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D103A6079F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796382428;
	b=iTRcmR/rjVTrKP7rck6odF7uXqt3eKsxVei7Y2rX4ajaQKGCL/9pS4eiEM1ge/IxyWU0
	 /dpFRSfvUtXtM+Qu+KFOIwtS7n+IOSkuvYRnGIhP4f9gvatJXowWjPGiuabfivNUaJ8bS
	 NRENMSjHz7+1YNtD1a81oRsESLPLzeuKjQ+yCun+ysIl6autzH5uzut3oHZmXBKxabSIM
	 +OZ8QKG6TWzbmCmLGyJw2ze/IfNxApbxrtjC98Cmi7uETnkZW3vwdkIG6XE4J8OQzh++x
	 cdTtT6almVZhI009kAfPDEX2nkZOka1KLjxVY5iwcYkPSmAXywbHADdnMicI3L8niSA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796382428;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:Message-ID:Date:MIME-Version:User-Agent:CC:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=HkSPoDcrSL5nJv8z7qLq52vZ1HoeRjrfboSJkecCPgw=;
	b=NJY8Y8bzF+jtsDTd//1SR+68U+OwtG0GUxegVv0Ivetm1+bzIfZK+u8UiAi8j0PbqCJ3
	 gHZSj/rS9n/2Qg6E6xZ3V2pt7Ffun7UGNCPpK/84eIlMWTnSQO8kf7LEEcFWjwr6o7GYc
	 LAcbxaZj5r2iil7xWp8FTN984LfiakrBS+wJpqO2aCNSRouLgok2GRcH4j9ssd+j7u9xG
	 GpL2XUvbDX+qlSYQSJanQ7PSHPCD97asuJm3vCGF824/l7SlpZPOXaTn55GKdJ0kZIi6B
	 uiK3bFBK71YasmuXoBaidE2edYYyXnLopuP0QRSfXt0iJygvwvCt06kIJWxX4kWn/UQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796382428;
	bh=HkSPoDcrSL5nJv8z7qLq52vZ1HoeRjrfboSJkecCPgw=;
	h=Date:CC:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=geJTLXSOUlQ6a6HZPj8JyDeZSMjIcQrQfLoMGKVS/T7I8yG+3K3EFwljeMGgmWKYE
	 5/l77RPVZ04X2rM5UbzXxTvOn066eVfx5RGH/utQzt4Itlw1OGe9lopBm06ndgC72S
	 Bf2se8ltTNHQuIkRjD5kzKZENW/QR0X6fFJ9t8vDZMITxTr2fW8vkhMwAdEWVeY8pV
	 mj7+6ipRKJ5tEgXTCXs26aBUDIDeW8+susHStDetXyMv6jt5E2HPWUq/ZzXx7/T2Rd
	 v51kBF6hzJWpdn0cr0KCcHutBfFI8zk7y5FxIHS9g1JkEtckuMKEjZaySVFFMCCn7q
	 9ChOltqmnBkQg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D103A6079F;
	Fri,  4 Dec 2026 11:07:07 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C33D3120
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 11:07:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A9C7740954
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 11:07:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tztGafXl0P9p for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 11:07:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A65A74064A
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.150.75
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.150.75;
 helo=mx0a-0002e601.pphosted.com; envelope-from=s-vadapalli@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=ZMrqZOMY; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=TCqzhCor
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A65A74064A
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 11:07:05 +0000 (UTC)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
 by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B4AS6Vi3085354;
 Fri, 4 Dec 2026 05:07:04 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=HkSPoDcrSL5nJv8z7qLq52vZ1HoeRjrfboSJkecCP
 gw=; b=ZMrqZOMYKpIgldqW9oMAM9OBkv106JhEPGJyN/5WJ1joGCQW8cx8oNE2+
 nAvd91BvgKJX1kmUXUIsqZ5X8at2chCTfEJXIUW0WPvKnPGLBCgS0FG/4ZNArm4T
 qku19bmShBGncAhWjwPQtdcCWX9DILNp/wuv8a0xqhgG7BOi77fEEP+CBVFSuRgw
 h6VyJfUM+VFgFvSbonlhkzmWwbV7S6JIgM/2HMDzdoR1s7B44RmTmsbE3+5AeX2e
 4+6ykiWMt0ZrpRDfP7hCywSMDMbl9PYOFqPODczy1M4PeomfRqEeR7+Q2VgxnMKc
 ed9RLNPiQuGIJCYrXW2b7JJ5L3Khg==
Received: from sa9pr02cu001.outbound.protection.outlook.com
 (mail-southcentralusazon11013025.outbound.protection.outlook.com
 [40.93.196.25])
 by m0384305.ppops.net (PPS) with ESMTPS id 4jbqa11gen-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 04 Dec 2026 05:07:03 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HkSPoDcrSL5nJv8z7qLq52vZ1HoeRjrfboSJkecCPgw=;
 b=TCqzhCordLxvXy5jYk8KawgzheQguSPSAy+OALSsMbSMRnV+b62Yo6R6o9cVVnOT+FSJsw5nEkgcv4mUFj9zuBOUwQp3iJZRxAYP9GyZbuK3B0WamYKLUbuzpnoBQT3ATTURey6p1+BySfcJJ3V0LU6p9aFDS+5+MT/ZJ3q1MEM=
Received: from BY3PR03CA0022.namprd03.prod.outlook.com (2603:10b6:a03:39a::27)
 by IA1PR10MB6073.namprd10.prod.outlook.com (2603:10b6:208:3af::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 11:07:00 +0000
Received: from EA8PEPF00000009.namprd05.prod.outlook.com
 (2603:10b6:a03:39a:cafe::4a) by BY3PR03CA0022.outlook.office365.com
 (2603:10b6:a03:39a::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Fri, 4
 Dec 2026 11:07:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 EA8PEPF00000009.mail.protection.outlook.com (10.167.249.232) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 11:06:59 +0000
Received: from DFLE205.ent.ti.com (10.64.6.63) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 4 Dec
 2026 05:06:15 -0600
Received: from DFLE212.ent.ti.com (10.64.6.70) by DFLE205.ent.ti.com
 (10.64.6.63) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 4 Dec
 2026 05:06:15 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE212.ent.ti.com
 (10.64.6.70) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 4 Dec 2026 05:06:15 -0600
Received: from [10.24.68.238] (uhda0492258.dhcp.ti.com [10.24.68.238])
 by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B4B6Cmp444378;
 Fri, 4 Dec 2026 05:06:13 -0600
Message-ID: <5f42b95a-3462-4f3c-aa05-ebe631ff2fa5@ti.com>
Date: Fri, 4 Dec 2026 16:36:12 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
CC: <trini@konsulko.com>, <u-boot@lists.u-boot-project.org>,
 <danishanwar@ti.com>, <u-kumar1@ti.com>, <s-vadapalli@ti.com>
Subject: Re: [PATCH 2/2] configs: j721e_evm_a72_defconfig: Enable config to
 auto-probe the Sierra PHY
To: Aksh Garg <a-garg7@ti.com>
References: <20261204105549.667127-1-a-garg7@ti.com>
 <20261204105549.667127-3-a-garg7@ti.com>
Content-Language: en-US
From: Siddharth Vadapalli <s-vadapalli@ti.com>
In-Reply-To: <20261204105549.667127-3-a-garg7@ti.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PEPF00000009:EE_|IA1PR10MB6073:EE_
X-MS-Office365-Filtering-Correlation-Id: e9b980c8-7351-4edf-54f1-08df51f6b7ad
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|22082099003|56012099006|261102123227099003|261021121427099003|10067099003|261009223027099003|4143699003;
X-Microsoft-Antispam-Message-Info: tXwOkWsnvdnrJVHyYBNpAP/g9jCOBmx5UMqumjhwhowcyydF/cnG78YhfhUvUA63BjFmyIb2izv7jR33THsvD603/qsEKtVyc/oPwu54znoaGsvVWudKc3ag1wwfhSJ2OI30L+V6WcbPmCMKW0wisi1vYU05ZSqKbaS16nZPS9nDXn+9Ep/jAXL68aSFdke7a/JhIDpjyp3H6qD7D7YUoZhiKdvbiiPILSjxbfmBuaK6+Tbs2vfSt6MpOpMCq8j4KrWBox8AhVqzId6HpHjacU0zUyk5tV/o9bITTvnTGX743Ncf0HOn5VZzv6Lb4sEpmA+PPQHAasoaoGHP8A6ob1iyMZxy/UR8l/CgsF59/sFPxBrTkSB7X9iU/bycxnOAHMZfRtw+JLZSmqoqtsgdd6ZlYPlW+GMAOaSfSuU0ghLLh7VfBEZKmAAGA0DDkgcvPJwLhVoNS+GNCvcRIVLfWB5+VoM7LBY+EjD0mwp5Al+vrz32nxCw/TXlRqqWVTvqWAbTJ1LFhGrxQi4HbTOJrnRJOZ7/HxBA33Oih2znyeE3AGvqGxIS5GHHQJ7oOektMLBBXRaG1crmdwL6hKS9tk8legfFvExaIQK4inbvSwysJDA48ofGpg4b8FDyMXOWAuvOFtbHU3OV1YE4+pGyx5QVeu2pmvY/h6LKowwlO6SUJdLgeqfttC4wCqtuGJwuPHX+i6tnGJwirAEfvIWOkg==
X-Forefront-Antispam-Report: CIP:198.47.21.195; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet201.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(56012099006)(261102123227099003)(261021121427099003)(10067099003)(261009223027099003)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: oZl1z2LiVUTg9xDvwJL2iTvAXA1t/FC0Qmuc8GSEjobzpABk0unkruS1t/4XhlSOfdjSX0/PxP8DPTGUppHHiqDNeHHkVEKIxGexbP20Lx8dy2PaZax5H6K/gjBjyqbLo5gLvmxOyJUQhlpIz4kaw/lmWHjLzDVUJ7FeYfEODsRmrW7xWR1+/vUyTZnNAqL69zO2TpQzW4UbV9jfFMvqpDNr0F67idflpIb7oY+D7Oq6ejauqjeEcjSsDRR+98qVhFuQD6X+QJ/6L96BhRgDByAnnHuX+AQt8ZvEJHBBdvui4gFEYfSefwuM4VZYPUR0uGKYLNGeKBwqz9RKOmDBncJ8iJ9QayE7Q7zzOHqhpnJ+nKZldbyRSJN5HqrdPeiMQhfVOI6UUydc1ewhrDfcThEz9EMSQ71ywX1r5LcYTnowMh5NX7AI7uCuygxBTThe
X-Exchange-RoutingPolicyChecked: kf8ru0BF+3PfzrjNDIK912bzqeoKeyvh2q9A0gE6DXtBOYC8IyIJVffz7wzqUatqPpeMCtKZRThWKjtbuYGOcDCr6Lpk5vpM5LnysceYN4JBc7KKotZqLCxnBOWKQyQLqrAmbSmKFLqUMY1GkJeFs0MDnhCXXoeEUcsy0Yp56JrM+sxL3kIlfVXUqhUMGaWl3++w9/6VaQp0EzX7d1Snc9LWYSbmGbGE8D3bdQcTtTvZRwp/WxAb/OMieAZ1CR+994dmMPOKOIVPfYb2u5mD+QmWk8bqIMX8gp7FPXj15MlmN/5UQhFTJKnZA1kOP2eEluWrxI+EO/DlFm2oc/E18g==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 11:06:59.3933 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e9b980c8-7351-4edf-54f1-08df51f6b7ad
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.195];
 Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: EA8PEPF00000009.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6073
X-Proofpoint-GUID: 6ho0Ee3swo4nhwTFO2TMi0BSh6tSRsMi
X-Authority-Analysis: v=2.4 cv=NvxE4MdJ c=1 sm=1 tr=0 ts=6b129ed7 cx=c_pps
 a=XslAgrSL5Auaid5C2fKBmA==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=SB4p7F-ZcGXp9q7Q-jUA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 6ho0Ee3swo4nhwTFO2TMi0BSh6tSRsMi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX0Ljbcn/Z12iO
 dj0UReEKyVQM8ROm6xtgWlKHk8TvEa3+eCzLyLVKqGlQwk5Ty1wovo0I/nuJUodG53z4DtYLgDh
 mOzbjJKuZzFacZrwFjnQ2/xpSWT91RjUmNTpdAbWQMMBv+w+/wB5X08W28hKxeEFZmlTW0XAXfS
 peP8NGKYQIqIb9ptJ9NiPGyWJvH8NkzRCO7eBwvD1XcLEadQnf0DWrXjHazZ0lDI6SF14cx05LN
 RB0We81vxKGhhd9eg94U5zGbhSFODeZ8pAvY+h1H2wl0JHwm4cI1fe0VPK3qbALQnyW8fDsp+DF
 TJtZV/Fn/5siZ9GWen08DXsZptzdd0VKE6wSuouB+VbPyPPFG4TVFBF4Dto3onQ5/tZAfiGggwE
 PQs8zPhvAu1lKZKs1S3AM3o9O6rUAWwh+hM/CYCK7h142poqgxIDVWlXs6IyWyj382J7wnKJx81
 mYRR1wf/pFh3MNfibmQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX9xyV010GC6Si
 CViBB5kFIlQfHoQtIb9K42ER8NzAE96Zt2ZjLQeYl1AcxWqqR+3lefQkxyQwngwjHHzSjAwFEgZ
 zcuMTISPwlRs86ibK5obPSfbfJKnn/Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 adultscore=0 priorityscore=1501 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044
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

On 12/4/26 4:25 PM, Aksh Garg wrote:
> TI's J721E EVM requires U-Boot to configure the Cadence Sierra PHY
> unconditionally after binding. This prevents any rproc firmware to
> configure the PHY, preventing multi-core race conditions.
> 
> Enable the PHY_CADENCE_SIERRA_AUTO_PROBE config for this purpose.
> 
> Signed-off-by: Aksh Garg <a-garg7@ti.com>

Reviewed-by: Siddharth Vadapalli <s-vadapalli@ti.com>

Regards,
Siddharth.

> ---
>   configs/j721e_evm_a72_defconfig | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/configs/j721e_evm_a72_defconfig b/configs/j721e_evm_a72_defconfig
> index ed94fff08853..e1c218062666 100644
> --- a/configs/j721e_evm_a72_defconfig
> +++ b/configs/j721e_evm_a72_defconfig
> @@ -155,6 +155,7 @@ CONFIG_TI_AM65_CPSW_NUSS=y
>   CONFIG_PHY=y
>   CONFIG_SPL_PHY=y
>   CONFIG_PHY_CADENCE_SIERRA=y
> +CONFIG_PHY_CADENCE_SIERRA_AUTO_PROBE=y
>   CONFIG_PHY_J721E_WIZ=y
>   CONFIG_PINCTRL=y
>   # CONFIG_PINCTRL_GENERIC is not set

