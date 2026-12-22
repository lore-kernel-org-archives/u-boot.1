Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B52A5606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 12:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Pbu70hXH;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=VTLdpjZ3;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Xe6P3u9v
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1046840712;
	Tue, 22 Dec 2026 12:17:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iwoNcvXLSOx3; Tue, 22 Dec 2026 12:17:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A47F54069F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797941870;
	b=J00Xagcj7yWZNEyROQ16gJwETWQ6j4RUnq70QaHnAihOhnleEjRQxKijj92wCFhrZ35D
	 g0f0T50RnNQzaXdK5XMuDU0+hkn7ojrJFofey0CeWO6uWd6B60RSlD1trHgPBT7EVSN7n
	 hg2C0/1qLhWKizV20Wl0q7ZbQYKs6jRYYZkbXZLhubdsX8ichBPiolJPNF3D+1FByxAfb
	 FGZKel0Xl0+8ljFPKRtw2Io1EeEbG1IODquozgSvCcRNCmRG0Ltv3rNNfd0BIBcAN/8l8
	 Nj1odcl4BG82dpy3dO2Y7mnAPpjS7LbEfzViShFKwJ9CEGS8UlaH429j5B7kqR4VUrg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797941870;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=UkH0BlIR1rE3Lv1hqBrxMIMLkZNiKMuNgtfnf37GnMY=;
	b=Uu1QvC3WLHlu6uNVMap+Ja5ILQ/M0bNu4Ej8Oc0oLhd7sDMf3AkMATp6pBCK0mNh7HlC
	 IhN2dSJXQgO+Q3Sgs2bQvr8va+TKMdkDmdPk7ygb8rPU9lIFePPpPgG59C8nCcRiXERJl
	 IpF7zenlLVcuEFlWe4NK8kditEvW+L5EkvrLwjMQPHKJRYeAuQu7rg5JNcEGNGGe+/h+u
	 xPbGHr48rrpFD2o878jIpkXhQdagmZPFHcgC9pPhiTSDGRzIOKP5wWZmZf+pHqUB7CLFk
	 8aWHteHDkC/o+s3VzNdzKKgE69100kf7GOhC6yy6iqO0mvw1izqrySfQfupBySNtNRw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797941870;
	bh=UkH0BlIR1rE3Lv1hqBrxMIMLkZNiKMuNgtfnf37GnMY=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Pbu70hXHuefJU8GvJvqIJ8Ywk5nUAn9FM/MdnAARB5SQEw6XSsCpFp1QNWKVBRkt7
	 aXj8hrjUKPQe/Focrbp0PiVtHNFPpAkqE3yoBo99aM936HmtJnDtBhmuWPi8FLNPSV
	 hF81ldgFjnVookHdwl6Q23rnOV5UfXxgE+WbdVI4ZyCyvxZCLECSKF4ad1vJQ91ywU
	 kXJYkiScuP2gQ1IluKBQi8jVYiW7iQ/s/8gOwGPewwBNIPeZekegsTVNle89BxXY5S
	 4XLRZRU1utZ79vvEoJe8GumHhTTUAYVoBRTg0K7y6kXmHvk7IaGIyPbA4h5jq0ftQg
	 umAQ0ADnH1w0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A47F54069F;
	Tue, 22 Dec 2026 12:17:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B868EF3
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 12:17:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A9FFF80D7A
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 12:17:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TbsS2ktWwmY3 for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 12:17:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6742880DC0
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.154.28
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.154.28;
 helo=mx0b-0002e601.pphosted.com; envelope-from=a-garg7@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=VTLdpjZ3; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=Xe6P3u9v
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com
 [148.163.154.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6742880DC0
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 12:17:46 +0000 (UTC)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
 by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM9Agq53613881; Tue, 22 Dec 2026 06:17:35 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=UkH0BlIR1rE3Lv1hqBrxMIMLkZNiKMuNgtfnf37Gn
 MY=; b=VTLdpjZ3GxMcRPZm7CJJkbxUIyCfvShxjtpCsvtM76JpvuUna0qJJJD3Q
 LafnKyev4GTkDDSaBCPZ9c8N8j34RFGRIT6d2AaBT6Y7Y+XkrBQAj1nYY/cRCPOL
 5sbLqmcy4ZLM5K41Dz/IJ4CvrH5Bc3cFoRgl1Kpi6uo2aiDYC31MvLaHVeB77u1f
 bEBTfEp0H6znajbaipJ9JyvlMnUWNdta937eGv0gWJ1KJqK8EIpGZxmxadzvqTEF
 FuMm5Awsqh4AVpfyeZoiLPjGETweeiWUXGn/+7Ky/LETqSmD9NPsRb1tf+yyzuoH
 xK806q2KjCWPqB2nNJE98JbcYGDnQ==
Received: from ph7pr06cu001.outbound.protection.outlook.com
 (mail-westus3azon11010058.outbound.protection.outlook.com [52.101.201.58])
 by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jqmv7s6mp-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 06:17:35 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UkH0BlIR1rE3Lv1hqBrxMIMLkZNiKMuNgtfnf37GnMY=;
 b=Xe6P3u9vx+lgPyiSNE45T3cI5tgKMehsPqA9N0Lz/nGIYzaRCkySNTdeooXUG4/8+wpZ3mlmsjM7LAJInHEa6fesZvD08khue6U3gmeXN5WUzV1Pbpq8ZLZwLiDHHqZLtAIJM0Em/iNBq+BA+ujm19PfOg/8Tbz6V1Yr9Dm9XN8=
Received: from PH7PR03CA0003.namprd03.prod.outlook.com (2603:10b6:510:339::8)
 by SJ2PR10MB7654.namprd10.prod.outlook.com (2603:10b6:a03:53b::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 22 Dec
 2026 12:17:32 +0000
Received: from BY1PEPF00026967.namprd05.prod.outlook.com
 (2603:10b6:510:339:cafe::8b) by PH7PR03CA0003.outlook.office365.com
 (2603:10b6:510:339::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 12:17:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BY1PEPF00026967.mail.protection.outlook.com (10.167.244.151) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 12:17:31 +0000
Received: from DLEE203.ent.ti.com (157.170.170.78) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 06:17:05 -0600
Received: from DLEE202.ent.ti.com (157.170.170.77) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 06:17:04 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE202.ent.ti.com
 (157.170.170.77) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 22 Dec 2026 06:17:04 -0600
Received: from a0507033-hp.dhcp.ti.com (a0507033-hp.dhcp.ti.com [10.24.68.129])
 by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BMCGqT33055956;
 Tue, 22 Dec 2026 06:17:01 -0600
From: Aksh Garg <a-garg7@ti.com>
To: <trini@konsulko.com>, <lukma@nabladev.com>, <mkorpershoek@kernel.org>,
 <michal.simek@amd.com>, <james.hilliard1@gmail.com>,
 <neil.armstrong@linaro.org>, <quentin.schulz@cherry.de>,
 <marek.vasut+renesas@mailbox.org>, <visitorckw@gmail.com>
CC: <u-boot@lists.u-boot-project.org>, <danishanwar@ti.com>,
 <s-vadapalli@ti.com>, <a-garg7@ti.com>
Subject: [PATCH 2/3] cmd: dfu: add support for DFU over PCI at U-Boot proper
Date: Tue, 22 Dec 2026 17:46:50 +0530
Message-ID: <20261222121651.2364425-3-a-garg7@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222121651.2364425-1-a-garg7@ti.com>
References: <20261222121651.2364425-1-a-garg7@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF00026967:EE_|SJ2PR10MB7654:EE_
X-MS-Office365-Filtering-Correlation-Id: 7128e6fe-72af-440a-9389-08df60258daf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|7416014|82310400026|18002099003|22082099003|10067099003|261026121527099003|261022105027099003|261028144727099003|261021123027099003|261022075727099003|261021121427099003|261022115727099003|261026140227099003|261102123227099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info: uu/Sj6c8OrSJUyKTTd4hHQPLYiOo8TE+vCW2n0rhKSQVXZu3/k572buh0pmwxLpRB3KY2Uuma3rPhotKfSoW/EvjLN9w2K+kq1jxwBnfGUndJOT1XOO3WxGEnpemfOEQbIeDwomerBo0CDH4QNRPUAWI5lsPt0ZcB++Ht0FG5W1vcBpMsd7Em+A9OSrr3wyBOgL3QoZkf7BbobvVDqpkfIyIOffKa2hrk039HD83xnqSnHW8ViKAMCdtv1kd1Z2x/97Nz6qnyMDQ01KFCeP2ETAFyKFfvX/pKQdEENLWOWmbqxvmxfQNkjWMDayOHTt7dAJ7Vu81glPXmgLJq7OX53vxI2a1xgqBN6No2XdA/cKosdz3v4TWr9GjfO/O4XWpZISbPm8XAA68932tHVjF68bwpNPFf8drWentX230JL8/KqHWIln3+I9dKIoJ++3kmZxCqeKxeBA8QclklxCOD5wN0oGeiXZ/xI+ggD30EHE6iJLzuZhW03mamr81/9TohX04NLIF5qgIk7islNGkBCLkLw2VXOlTxPirowbF7FwhDevYfudwfNLBP/Urdbmm51o1MXs/XMeS+t30x4mznEa4JP9+f6x10MqrN4BckUf3v1qgpbX5FtCy5FQGS0AezjpEMgfD72RWVq44B8fAwdAObBkyH6jk+9BCLR9T1umfFC9rPQNbPYglthA2KTwwQK60JDM86B9sz67dMi/6FA==
X-Forefront-Antispam-Report: CIP:198.47.23.195; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:lewvzet201.ext.ti.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(7416014)(82310400026)(18002099003)(22082099003)(10067099003)(261026121527099003)(261022105027099003)(261028144727099003)(261021123027099003)(261022075727099003)(261021121427099003)(261022115727099003)(261026140227099003)(261102123227099003)(261009223027099003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 3KeapVSt345aom8G5aqTIsEkbn1GayMtTJGRg6th089X7BC4v1Im4+P7wtqBePGMsJOXyz2Q428VDFr6uVLjtBEPVLwCvaCEG4oMwP1wpyiVp5e3X1HBBMiAISzFKgKl1n5ZbQy+1kMaXgNBD9IF95TrKW/eM6MKkD/5q8Ib5z5cIVFLQeR3x/CGwORPN6xict62P2ygJT584ko0Js+FfDnD2vNtOMjlkWfK0PPPbHto86S2GYDUPamUPhUArISbNy9GZ0K2rJH9oGmMiYKu/LovvMUfAdtpmDybaQrI9Dyd4CzcTFXyeEAxoLsqShU4CmC9K4Jso3TUDLQSf04VP3dFY/yIJbDXAqiYBRv3+n02iJxfneX+CozWiEXtIhxfW9w6A6DwEP8l4EQDF0yg6LvBWZE95RA+njr4XPKvKisG1jRKHhkTH4B5PnP6l4lo
X-Exchange-RoutingPolicyChecked: hwMHuLLe7+XeLs3k85At9GyX3o3xA0zjhGSCsBZBU7pImUTqwsVeT0Ha4NZ2SyYZ2jnM8AOD0DznCNXSeIHApJBqtu3//aV9YGdc1e2YeGJLTiugiK6MDfebsCBqBM9pyAhG+nCIK1+Vt6/Jt5KKKhpYX/l5ZOEMlrhw8zyUsxDG7XSq59d28nk+DGA9m0Z8tH0/rgNLzlek2YYQQIs1LgTG2uuHaz/I8hrsCQddQbpub4x5JCIAi4o4MelmgWbCAqtnbrg4JdO9qsbqBAl+rA9Ax5/TnAGdSJc4/Ysqn5YveeSLJtXTFXQ2pq6B90nhT/3M5VjowXuscyd7P1E6PQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 12:17:31.5701 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7128e6fe-72af-440a-9389-08df60258daf
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.23.195];
 Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF00026967.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR10MB7654
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzMiBTYWx0ZWRfXwp7I08V4g8As
 JBPcvq3Gtgf6V4JW+xzET2pPRdr4c3lvK3T4XWtOm2oez3LQN5KUd0iGy7AoeMlHPAJ/sJMkNV9
 hp+ntToVm0TBoGaVwjv2Ld+0ZaH6HC+/6Spv7kApFJg+xJXVLnkJyPx3GyAH04uma98DevkrK2D
 5CZ1A/xCgME03fYHsTorUeCvXe+Sjj9etjXoPJz40RtMBAHpbxnL76XZFp5kI5PdjIReEkDnoLi
 hRN53MX0pHRsZ9Sy0zbjMrp9S4EYm2RydpeMRcqaex8QQNIeJR+npwJawLipMblLe2XYZMcfY7V
 plUGXiRxMKz73X9KxEEdtFzsHKTm+6b8UeZuM/MKTXywiTVi0LNMi5BXQuiQgXR7kPcDEaCKdK/
 ze1iax/q9gAhmdyDsW8AnrfsIsEJg+VcWHQc/JxuvXPvpb1mrBtjbxCCslcS7GvvLwM/q9e17D9
 nUVPgEH5hiDdqFR/C6Q==
X-Proofpoint-ORIG-GUID: 0gVHTO5w_W2BGDBm0PAu80UDvKYXHybV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzMiBTYWx0ZWRfXx1BBFdZXELvn
 XlqJwz5Eey9PbhfLa6AxSAE8lTa6btsEgYK6CY1t1Kec6DRQBdWESUTOB3u1GzQNY3sHp+hBEUN
 THZUnLdNFlnuaQH9elwlP8E6P3wM5vE=
X-Authority-Analysis: v=2.4 cv=HrjjiETS c=1 sm=1 tr=0 ts=6b2a6a5f cx=c_pps
 a=jKN40M1qUjEArv1iOeQWeA==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8 a=YwrPU8WbuD20ycsGoV8A:9
X-Proofpoint-GUID: 0gVHTO5w_W2BGDBm0PAu80UDvKYXHybV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 clxscore=1011 priorityscore=1501 suspectscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220032
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for DFU over PCI by extending the DFU framework in U-Boot
proper to support 'pci' as a new transport to the dfu command, analogous
to the existing 'usb' and 'tftp' transports.

Traditionally, DFU is used over USB where a device enters DFU mode and
allows a host to upload firmware images via the USB interface. The SPL
stage already supports DFU over PCI endpoint, where a connected PCIe
Root Complex (host) transfers images directly into device memory over
the PCIe bus. This patch extends the same capability to U-Boot proper,
enabling firmware flashing to the persistent storage in addition to
RAM loading.

The target device to be flashed acts as a PCI endpoint, exposing a BAR
window. For each image to transfer, the host writes the image to BAR+0,
the image name at BAR+bar_size-72, image size at BAR+bar_size-8, and a
magic word at BAR+bar_size-4 to signal completion. The endpoint then
writes the received data to the configured destination using the existing
DFU entity framework (dfu_write_from_mem_addr).

Usage:
  dfu pci <PCI_controller> [<interface> <dev>] [<timeout>] [list]

Signed-off-by: Aksh Garg <a-garg7@ti.com>
---
 cmd/dfu.c           | 157 ++++++++++++++++++++++++++++++++++++++++----
 common/Makefile     |   4 +-
 drivers/dfu/Kconfig |  43 ++++++++++++
 3 files changed, 191 insertions(+), 13 deletions(-)

diff --git a/cmd/dfu.c b/cmd/dfu.c
index 46f0190588e0..5f8414429ce3 100644
--- a/cmd/dfu.c
+++ b/cmd/dfu.c
@@ -17,6 +17,88 @@
 #include <g_dnl.h>
 #include <usb.h>
 #include <net.h>
+#include <cpu_func.h>
+
+#ifdef CONFIG_PCI_DFU
+
+#define ALT_NAME_STRING_SIZE	64
+#define ALT_IMG_SIZE		4
+#define MAGIC_WORD_SIZE		4
+#define PCI_DFU_CTRL_SIZE	(ALT_NAME_STRING_SIZE + \
+				 ALT_IMG_SIZE + \
+				 MAGIC_WORD_SIZE)
+
+static int pci_dfu_transfer(void)
+{
+	void *addr = (void *)CONFIG_PCI_DFU_SPL_LOAD_FIT_ADDRESS;
+	u32 magic_word_offset, image_size_offset, magic_word;
+	char *alt_name;
+	int ret;
+
+	alt_name = (char *)(addr + CONFIG_PCI_DFU_BAR_SIZE - PCI_DFU_CTRL_SIZE);
+	magic_word = CONFIG_PCI_DFU_MAGIC_WORD;
+	magic_word_offset = CONFIG_PCI_DFU_BAR_SIZE - MAGIC_WORD_SIZE;
+	image_size_offset = magic_word_offset - ALT_IMG_SIZE;
+
+#ifdef CONFIG_DFU_TIMEOUT
+	unsigned long start_time = get_timer(0);
+	unsigned long wait_time = dfu_get_timeout();
+#endif
+
+	while (1) {
+		struct dfu_entity *dfu;
+		u32 size;
+		int alt;
+
+		memset(alt_name, 0, ALT_NAME_STRING_SIZE);
+		(*(u32 *)(addr + magic_word_offset)) = 0;
+		flush_dcache_all();
+
+		while (1) {
+			if (*(u32 *)(addr + magic_word_offset) == magic_word)
+				break;
+			invalidate_dcache_all();
+			if (ctrlc())
+				return 0;
+
+#ifdef CONFIG_DFU_TIMEOUT
+			if (wait_time && get_timer(start_time) > wait_time) {
+				printf("Inactivity timeout, abort PCI DFU\n");
+				return 0;
+			}
+#endif
+		}
+
+		alt = dfu_get_alt(alt_name);
+		if (alt < 0) {
+			printf("PCI DFU: unknown alt '%s'\n", alt_name);
+			return -ENODEV;
+		}
+
+		dfu = dfu_get_entity(alt);
+		if (!dfu) {
+			printf("PCI DFU: entity not found for alt %d\n", alt);
+			return -ENODEV;
+		}
+
+		size = *(u32 *)(addr + image_size_offset);
+		if (!size || size > CONFIG_PCI_DFU_BAR_SIZE - PCI_DFU_CTRL_SIZE) {
+			printf("PCI DFU: invalid image size %u for '%s'\n",
+			       size, alt_name);
+			return -EINVAL;
+		}
+
+		ret = dfu_write_from_mem_addr(dfu, (void *)addr, (int)size);
+		if (ret) {
+			printf("PCI DFU: write failed for '%s': %d\n",
+			       alt_name, ret);
+			return ret;
+		}
+
+		printf("PCI DFU: write for '%s' complete\n", alt_name);
+	}
+}
+#endif /* CONFIG_PCI_DFU */
 
 static int do_dfu(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 {
@@ -47,6 +129,31 @@ static int do_dfu(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 	if (!strcmp(argv[1], "tftp"))
 		return update_tftp(value, interface, devstring);
 #endif
+
+	if (!strcmp(argv[1], "pci")) {
+		if (!IS_ENABLED(CONFIG_PCI_DFU)) {
+			printf("DFU over PCI is not supported\n");
+			return CMD_RET_FAILURE;
+		}
+
+		if (argc < 3)
+			return CMD_RET_USAGE;
+
+		if (argc >= 5) {
+			interface = argv[3];
+			devstring = argv[4];
+		} else {
+			interface = NULL;
+			devstring = NULL;
+		}
+
+#ifdef CONFIG_DFU_TIMEOUT
+		value = 0;
+		if (argc == 4 || argc == 6)
+			value = simple_strtoul(argv[argc - 1], NULL, 0);
+#endif
+	}
+
 	ret = dfu_init_env_entities(interface, devstring);
 	if (ret)
 		goto done;
@@ -61,6 +168,18 @@ static int do_dfu(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 		goto done;
 	}
 
+#ifdef CONFIG_PCI_DFU
+	if (!strcmp(argv[1], "pci")) {
+		int controller_index = simple_strtoul(argv[2], NULL, 0);
+
+		ret = pci_dfu_setup(controller_index);
+		if (ret)
+			goto done;
+		ret = pci_dfu_transfer();
+		goto done;
+	}
+#endif
+
 #ifdef CONFIG_DFU_OVER_USB
 	int controller_index = simple_strtoul(usb_controller, NULL, 0);
 	bool retry = false;
@@ -82,31 +201,45 @@ done:
 	return ret;
 }
 
+#ifdef CONFIG_DFU_TIMEOUT
+
+#define DFU_TIMEOUT_USAGE	"[<timeout>] "
+#define DFU_TIMEOUT_HELP	"    [<timeout>] - specify inactivity timeout in seconds\n"
+
+#else
+
+#define DFU_TIMEOUT_USAGE	""
+#define DFU_TIMEOUT_HELP	""
+
+#endif
+
 U_BOOT_CMD(dfu, CONFIG_SYS_MAXARGS, 1, do_dfu,
 	"Device Firmware Upgrade",
 	""
 #ifdef CONFIG_DFU_OVER_USB
-#ifdef CONFIG_DFU_TIMEOUT
-	"<USB_controller> [<interface> <dev>] [<timeout>] [list]\n"
-#else
-	"<USB_controller> [<interface> <dev>] [list]\n"
-#endif
+	"<USB_controller> [<interface> <dev>] " DFU_TIMEOUT_USAGE "[list]\n"
 	"  - device firmware upgrade via <USB_controller>\n"
-	"    on device <dev>, attached to interface\n"
-	"    <interface>\n"
-#ifdef CONFIG_DFU_TIMEOUT
-	"    [<timeout>] - specify inactivity timeout in seconds\n"
+	"    on device <dev>, attached to interface <interface>\n"
+	DFU_TIMEOUT_HELP
+	"    [list] - list available alt settings\n"
 #endif
+#ifdef CONFIG_PCI_DFU
+#ifdef CONFIG_DFU_OVER_USB
+	"dfu "
 #endif
+	"pci <PCI_controller> [<interface> <dev>] " DFU_TIMEOUT_USAGE "[list]\n"
+	"  - device firmware upgrade via <PCI_controller> PCI endpoint\n"
+	"    on device <dev>, attached to interface <interface>\n"
+	DFU_TIMEOUT_HELP
 	"    [list] - list available alt settings\n"
+#endif
 #ifdef CONFIG_DFU_OVER_TFTP
-#ifdef CONFIG_DFU_OVER_USB
+#if defined(CONFIG_DFU_OVER_USB) || defined(CONFIG_PCI_DFU)
 	"dfu "
 #endif
 	"tftp [<interface> <dev>] [<addr>]\n"
 	"  - device firmware upgrade via TFTP\n"
-	"    on device <dev>, attached to interface\n"
-	"    <interface>\n"
+	"    on device <dev>, attached to interface <interface>\n"
 	"    [<addr>] - address where FIT image has been stored\n"
 #endif
 );
diff --git a/common/Makefile b/common/Makefile
index 6f088b20aef8..202c488f16f1 100644
--- a/common/Makefile
+++ b/common/Makefile
@@ -95,7 +95,9 @@ endif
 obj-y += cli.o
 obj-$(CONFIG_FSL_DDR_INTERACTIVE) += cli_getch.o cli_simple.o cli_readline.o
 obj-$(CONFIG_STM32MP1_DDR_INTERACTIVE) += cli_getch.o cli_simple.o cli_readline.o
-obj-$(CONFIG_DFU_OVER_USB) += dfu.o
+ifneq ($(CONFIG_DFU_OVER_USB)$(CONFIG_PCI_DFU),)
+obj-y += dfu.o
+endif
 obj-y += command.o
 obj-$(CONFIG_$(PHASE_)LOG) += log.o
 obj-$(CONFIG_$(PHASE_)LOG_CONSOLE) += log_console.o
diff --git a/drivers/dfu/Kconfig b/drivers/dfu/Kconfig
index 1cc2595eb019..b418fefc11f1 100644
--- a/drivers/dfu/Kconfig
+++ b/drivers/dfu/Kconfig
@@ -13,6 +13,49 @@ config DFU_OVER_TFTP
 	bool
 	depends on NET
 
+config PCI_DFU
+	bool "DFU via PCI endpoint"
+	depends on CMD_DFU
+	depends on PCI_ENDPOINT
+	help
+	  This config enables support to download firmwares on the target
+	  over PCI endpoint.
+
+if PCI_DFU
+
+config PCI_DFU_VENDOR_ID
+	hex "PCI Vendor ID advertised by the PCI DFU endpoint"
+	help
+	  A 16-bit PCI Vendor ID for endpoint device for DFU over PCIe.
+
+config PCI_DFU_DEVICE_ID
+	hex "PCI Device ID advertised by the PCI DFU endpoint"
+	help
+	  A 16-bit PCI Device ID for endpoint device for DFU over PCIe.
+
+config PCI_DFU_MAGIC_WORD
+	hex "Completion magic word for PCI DFU boot"
+	default 0xdeadbeef
+	help
+	  Specify the magic word which will be written to a specific
+	  address to signal the completion of transfer of firmware
+	  when using DFU over PCIe.
+
+config PCI_DFU_SPL_LOAD_FIT_ADDRESS
+	hex "Physical address of the PCI DFU staging buffer"
+	help
+	  Specify the physical address used as a staging buffer to download
+	  the firmware via DFU over PCIe.
+
+config PCI_DFU_BAR_SIZE
+	hex "BAR size to advertise for PCI DFU"
+	default 0x800000
+	help
+	  Size of the BAR to be advertised to the Root Complex. The size should
+	  be larger than the biggest image to be transferred via DFU over PCIe.
+
+endif # PCI_DFU
+
 config DFU_WRITE_ALT
 	bool
 
-- 
2.34.1

