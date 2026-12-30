Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B6EC606A335
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 05:54:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qFWK6qsN;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=RZ/IWHWO;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=DYaTvgpn
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 59F6F6071E;
	Wed, 30 Dec 2026 05:54:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UjwFrUdJZV38; Wed, 30 Dec 2026 05:54:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5F6C5606C7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798610057;
	b=as7lYmOHmxh4hbiuhAX1CcEnrGai6NDKaKES45Dm14giZiT0muKvsiJiQN9cldBsQINz
	 MRGSOffS+ja/TwUa66+T5BEwoaKKIKBlmWvQ6l+5wDirNlH5/27ve5qEal8l/+rO6sNbI
	 dYtdN/su170uPkpmTIaWfTqEZy1i2e4PSUOo+Hfa0d2kwJFZSgdio+LoC18N3dy0erfZ1
	 VrY9SznKNIq6qK3B9L6d/y9VIacQi2V0SCe02Ikt4whBh09b5TwrqjhtNidj2sgZWn7ny
	 /ekZ/tJ7iuiqv1ESCFjscX55YJTwTlQWtPjpBVR5FKlAt3t4JHxngv4pnmJRe73R8Ew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798610057;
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
	bh=Mo4j+RMJrawSAp7CIbHq9cHOnXxyVxpjQkpBZQgrOco=;
	b=ON1r/ZbWVLk74dJiakXUP/kUxeGSWWMYXPMZJwqGEbCEB8CXyHTODSme1DnhB9RUBAgl
	 8WHWvrhCKRLekdIjDXtIZCTuyrryIk/cYsI8ENE1AhoN7nOEDgiy6EA3YWb4G0yB49EHK
	 x/7qVlWsmdC9tLAtR1bR7739CgUclGB+OI/YqldCY06QcmyFv41jMbTkt/4ZQv85LSnnd
	 UWsLKcMWmH99vTIhgqsXO2iSXbK+32VL3BuKRCSlIpYJ+lw5eyw92FjfO+GsAGPwTXuvx
	 ljbeyEs4VF/4NCupUnf3Oh6eMcvFDC7bVRizcppID56MIL9iS6QcSQelLIOQCQ1j2lg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798610057;
	bh=Mo4j+RMJrawSAp7CIbHq9cHOnXxyVxpjQkpBZQgrOco=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qFWK6qsNekLirIzaG3LAT/XPhUkt/H3zFjuS5aOVLVzZFwaYKkcIL3kt5vDrG2hAQ
	 pyOCN3IPdQHH0lBWH5cH7UH8TR/WWsgUTga2LydzmtmTGi3y3eznKmzW36K9plNmAo
	 frkSIMJgXoR+IV6pgqcfnTOEG50xyrV9EgPnykyOZo+4sV6r6367tiulcCw/itoOm1
	 vwjmE4+TUkKBcjEksMMrkVFdsK5UR/p3vEF/nRVF6sTkUdqKPnQWncTTpD+o6JMmYo
	 o7FVonbBPCPL8V+oGL7/eU6DAUBT0ORWVhv+aYOfvmP67j8e/u+ZN4RkhQz+uSnmss
	 QWn34Bn3wpc8w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5F6C5606C7;
	Wed, 30 Dec 2026 05:54:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id DC286D7
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 05:54:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CDA0A40135
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 05:54:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5Un0g0b3D7V3 for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 05:54:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 3DBB6400A8
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.154.28
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.154.28;
 helo=mx0b-0002e601.pphosted.com; envelope-from=a-garg7@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=RZ/IWHWO; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=DYaTvgpn
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com
 [148.163.154.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3DBB6400A8
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 05:54:11 +0000 (UTC)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
 by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BU1eG682378290; Tue, 29 Dec 2026 23:54:03 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=Mo4j+RMJrawSAp7CIbHq9cHOnXxyVxpjQkpBZQgrO
 co=; b=RZ/IWHWOJnm+k+G237Fdwi2MJav4UBNfaz4zKmZANAJl1F3tplc3Y9Tvs
 DgH+DjKfgkv7aKRChgNTSGCFkVRdCgvry6v4ckazzqjrxZcaG0NNDu3aa7LideSL
 4mc4faKVUdpqrzXvfQWaT+8kvG/17g59eF+cdmF+qcbBa8jXs5STGV+ZBc5R20oC
 xtxD6eZFSVLhpR67bgpS5OUBotTQd5xhdhPJb1wHeAmyM5Zn5wplaxl7BH3z3KNm
 Ix27Qn5KroYQprxLO4oGojVwD/XSVRd86fKmqH/IDfZIw3hW0mT4VVovf87516nR
 u2rRTGZ2B617StrSF7pJJvjqkwOmQ==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11013032.outbound.protection.outlook.com
 [40.107.201.32])
 by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jvqtus285-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 29 Dec 2026 23:54:03 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Mo4j+RMJrawSAp7CIbHq9cHOnXxyVxpjQkpBZQgrOco=;
 b=DYaTvgpnsh5qF1qKBuy4jU53do/268b5CyX6zfmuETT3mDq7dhXcL0Eq//yBCa++fwLJ8uu+cIgYzk5/cJicuu2om3TMfGKFIa0PKvgQvRwcr0lwwXXA7xS/aTlUpex6mVROEKECPjy/CF2MLzIkjPl9Wo/kOkHs1uNR9nPt9ag=
Received: from BN9PR03CA0334.namprd03.prod.outlook.com (2603:10b6:408:f6::9)
 by PH7PR10MB5829.namprd10.prod.outlook.com (2603:10b6:510:126::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 30 Dec
 2026 05:53:58 +0000
Received: from BN3PEPF00022BBE.namprd04.prod.outlook.com
 (2603:10b6:408:f6:cafe::8b) by BN9PR03CA0334.outlook.office365.com
 (2603:10b6:408:f6::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Wed,
 30 Dec 2026 05:53:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 BN3PEPF00022BBE.mail.protection.outlook.com (10.167.248.119) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Wed, 30 Dec 2026 05:53:56 +0000
Received: from DFLE206.ent.ti.com (10.64.6.64) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 29 Dec
 2026 23:53:20 -0600
Received: from DFLE209.ent.ti.com (10.64.6.67) by DFLE206.ent.ti.com
 (10.64.6.64) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 29 Dec
 2026 23:53:19 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE209.ent.ti.com
 (10.64.6.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 29 Dec 2026 23:53:19 -0600
Received: from a0507033-hp.dhcp.ti.com (a0507033-hp.dhcp.ti.com [10.24.68.129])
 by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BU5qpkq2082048;
 Tue, 29 Dec 2026 23:53:14 -0600
From: Aksh Garg <a-garg7@ti.com>
To: <trini@konsulko.com>, <lukma@nabladev.com>, <mkorpershoek@kernel.org>,
 <vigneshr@ti.com>, <m-chawdhry@ti.com>, <ccaione@baylibre.com>,
 <michal.simek@amd.com>, <Michael.Srba@seznam.cz>,
 <james.hilliard1@gmail.com>, <neil.armstrong@linaro.org>,
 <quentin.schulz@cherry.de>, <marek.vasut+renesas@mailbox.org>,
 <visitorckw@gmail.com>, <anshul@vominov.com>,
 <padmarao.begari@amd.com>, <daniel@makrotopia.org>
CC: <u-boot@lists.u-boot-project.org>, <danishanwar@ti.com>,
 <s-vadapalli@ti.com>, <a-garg7@ti.com>
Subject: [PATCH v2 4/6] dfu: Rename PCI_DFU config to DFU_OVER_PCI
Date: Wed, 30 Dec 2026 11:22:48 +0530
Message-ID: <20261230055250.948122-5-a-garg7@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230055250.948122-1-a-garg7@ti.com>
References: <20261230055250.948122-1-a-garg7@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BBE:EE_|PH7PR10MB5829:EE_
X-MS-Office365-Filtering-Correlation-Id: e0cbe4a5-ee90-40e9-b2a3-08df66394b2d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|261223233116899003|82310400026|36860700016|23010399003|1800799024|56012099006|921020|18002099003|22082099003|261026140227099003|261021123027099003|261021121427099003|261026121527099003|261102123227099003|261022115727099003|261009223027099003|261022075727099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: LAgQhLGwv1z9n2Squ1PEj76szFXyfylb6TYI696pwymGUYt+aYFvid5MvCH7E3XVJtjaWP1XCMTJEx3iwy5YNvmSx7aZ1/6Rmrfs7o6WbGbxnDjmI7QaoOG/7jn9jeJQ7C8SqQG5W7q7noMQzIugJKl3iM02h06ZM9W/0a4nEPjJ4dQqw2x6oGa+zw8a7909si1UX9846E+pnPBtg6dBTxHt4erg6q0ouqSWjwt9uQuqVgjfyXpjcp2DVob1SRrKcWcmvaZR9c5KgvP3InAanTERqm/eSMICKcvaP0kpWl9MBXQV/oe8cCxPdJZyfdcaZywM/2vDOoCgwh6vR5En5UCMbGzBV5LTHZqmEgiY4hLqXuSCS5eYPgDViQA9GJ+4nCBOBeDlFkuuMETj7TlsKclJakIEvyvdq15yuAq9y0mPESH/K/4/JjaSn72A20RZ67lekJNEcAyBuMj3Ax+Zi+AIwCJfEgwgLKCrbN9Wm8e+DBu25Qyp8CaAF07xmDP8kwHk+cUgYbMuGjrezqLpmEqIx6BYFTBWzWxigU+iWiSGwb6+YXEkSn4L+Zs7YDiMyTMEViDf2+03UtglUEPVrlwwcHUUVaRGvu/BIb2p8DYyTUAeOjwUFy8b1bbcWHrNG/ZRoznhsw2t9hpQir3SLhoFZDfYQwi+luYDOO0fn3gpSpfU+ry/vAoIYMVU19tjsyNkTKqaBpg+MAjtxsN05mjZHYqMa4gXwKuE4uhVz/cfPMvp7cC4WBRWRBMMcs8S
X-Forefront-Antispam-Report: CIP:198.47.21.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet200.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(261223233116899003)(82310400026)(36860700016)(23010399003)(1800799024)(56012099006)(921020)(18002099003)(22082099003)(261026140227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261102123227099003)(261022115727099003)(261009223027099003)(261022075727099003)(261022105027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /fgGyZmpPjycbrlO7cLFlvi+8O9n46O2WT8Vm8mD20XdBXhwGjIPSjuVB3ZMNFVwuS/6UNBM48aiI9y8WMx21Fpxn9KJwxZV9NXs7GncBrIyMLFS1TGUG56M5y30wYxRo5LQGZBMXHbGC0ru2CM2cNshTyFUnqGQhOy+g4xYXaSagCDSU43Fu+nZ8cmBdtV/AM+O9OSN4rz/1F9LV86ass9Bu2r/WIvJ75f/ioFRgSldcWjIN5zKIEaRUPikOU1NauEPxb3BghN5d7CW+x1SJbOk6O1O4Iy2TXzdNYnzytiQ1UEemy+ReeLNhQs34rFkamN8k5AK9U5i8DajdO0wKSJs3equNXn80PXE/8YNX7Vd1ESs5EdZj4wZweIFIGZPm/nXgrOHZZ8vbm56JiYmTKZOl2qDJKmO2/WPnB8XCrc2yB11zGHK+zCFKz3e2Lca
X-Exchange-RoutingPolicyChecked: dIRwY55rk/VWTo1VYq3R+FN96m1FHpuUcnVFjXzLJfnaqP46xSSNCuw+pdSSUK3JdU+zMoVoT2ufoDOHK5fbFSHQDPrKmIP4fqrnpaLaA9m1QpUNtL4hkZN55FhOxmZfSGje3OwWwIoWimt/xf0PJOMFW5Rd8Yey4xhZuNI5UKhzSsE7me5aVSB2y+GFYNIA+PZ+XxPDzIWoHGm5IVyeaBeAsj4xAFifKYZEvCjydChvfmEbUqVU7DPFWMiTQAEdQTejf5jB7gPWJTMuaFzkDKy5CVqOx1k0xn1I2eeCPtYfRJSvj/H7TsLgsjCpEmkXFIqLJ5hJCICDBcy51cntIw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 05:53:56.9175 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e0cbe4a5-ee90-40e9-b2a3-08df66394b2d
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.194];
 Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BBE.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB5829
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyMyBTYWx0ZWRfX/uY21DTpnf9j
 wG5+WmEh362NLXOeubnCKNJ3TVI+tMdIRvpp2s23xKjnLNIvtH2Bx5psv90vQdjQQkA0znMn2hh
 q2369TjaFFYC45RRO+hIgbYZl9fxmTlG8J+wfMfh3wDxuzWljzKDFOauQKSdx6Auf7KSM8lB8YL
 k7iDPjWa4Pyt7uyCJHV4Mpv19l4SHnWSiVqZ9uBN1yUv36zzEFFuGVzeMgVVu+6yxGI9AM6V/hG
 kN0zI1JHtyZ0rLKp4NzO/80dXdTI+mcTLJalQAR1yT1aDgSxXW8m3SxppVUDKerSSe5jwJKAs6g
 dHpYAtjHgjz+uCaTmg38HG52DL4o3WdynfcZph0JSi1ZyLscrCOIXAWBuzi+OO/mxw+9Hi7Vu2Y
 9wAPQlFyAMaTtr4i8Tp6/q/nVwyjh4bEpEOGB2kOkEnNDvNqfwHPt1Nz/ToFmv/UCZRTWGnTudG
 s+7cC3qWw8WAYigAOXA==
X-Proofpoint-ORIG-GUID: vcYQ7ZR3UuD_4EkUFvPBpVUAAfXytqVY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyMyBTYWx0ZWRfXw7FB+KV09G5q
 VI9AOeEzJ1TdziTsHt6v9q+hA7E9qo5HoIaHovcC0bBUK6Mrgr+/NFHzWgTHJ6dks2zgh4XYVUu
 924nQvwnx/6iAx0YVoMcXerPaVCRVZA=
X-Authority-Analysis: v=2.4 cv=Jb4pPkKV c=1 sm=1 tr=0 ts=6b349c7b cx=c_pps
 a=/wW/AzpUxuI2oar4/bQbzw==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22
 a=sozttTNsAAAA:8 a=b7IlmWIJG0UMkKL_KbsA:9
X-Proofpoint-GUID: vcYQ7ZR3UuD_4EkUFvPBpVUAAfXytqVY
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12010
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300023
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

The DFU transport configs are named as DFU_OVER_{transport} instead of
{transport}_DFU. Rename the PCI_DFU config to DFU_OVER_PCI to follow the
same convention.

No functional change intended.

Signed-off-by: Aksh Garg <a-garg7@ti.com>
---
 cmd/dfu.c                        | 8 ++++----
 common/Makefile                  | 4 ++--
 common/dfu.c                     | 4 ++--
 common/spl/Kconfig               | 2 +-
 common/spl/spl_dfu.c             | 2 +-
 common/spl/spl_ram.c             | 6 +++---
 configs/am64x_evm_a53_defconfig  | 2 +-
 configs/am64x_evm_r5_defconfig   | 2 +-
 configs/am69_sk_a72_defconfig    | 2 +-
 configs/am69_sk_r5_defconfig     | 2 +-
 configs/j742s2_evm_a72_defconfig | 2 +-
 configs/j742s2_evm_r5_defconfig  | 2 +-
 configs/j784s4_evm_a72_defconfig | 2 +-
 configs/j784s4_evm_r5_defconfig  | 2 +-
 drivers/dfu/Kconfig              | 2 +-
 include/dfu.h                    | 2 +-
 16 files changed, 23 insertions(+), 23 deletions(-)

diff --git a/cmd/dfu.c b/cmd/dfu.c
index 7ae7d2cf5593..b88d9d93f2bf 100644
--- a/cmd/dfu.c
+++ b/cmd/dfu.c
@@ -49,7 +49,7 @@ static int do_dfu(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 #endif
 
 	if (!strcmp(argv[1], "pci")) {
-		if (!IS_ENABLED(CONFIG_PCI_DFU)) {
+		if (!IS_ENABLED(CONFIG_DFU_OVER_PCI)) {
 			printf("DFU over PCI is not supported\n");
 			return CMD_RET_FAILURE;
 		}
@@ -86,7 +86,7 @@ static int do_dfu(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 		goto done;
 	}
 
-#ifdef CONFIG_PCI_DFU
+#ifdef CONFIG_DFU_OVER_PCI
 	if (!strcmp(argv[1], "pci")) {
 		int controller_index = simple_strtoul(argv[2], NULL, 0);
 
@@ -138,7 +138,7 @@ U_BOOT_CMD(dfu, CONFIG_SYS_MAXARGS, 1, do_dfu,
 	DFU_TIMEOUT_HELP
 	"    [list] - list available alt settings\n"
 #endif
-#ifdef CONFIG_PCI_DFU
+#ifdef CONFIG_DFU_OVER_PCI
 #ifdef CONFIG_DFU_OVER_USB
 	"dfu "
 #endif
@@ -149,7 +149,7 @@ U_BOOT_CMD(dfu, CONFIG_SYS_MAXARGS, 1, do_dfu,
 	"    [list] - list available alt settings\n"
 #endif
 #ifdef CONFIG_DFU_OVER_TFTP
-#if defined(CONFIG_DFU_OVER_USB) || defined(CONFIG_PCI_DFU)
+#if defined(CONFIG_DFU_OVER_USB) || defined(CONFIG_DFU_OVER_PCI)
 	"dfu "
 #endif
 	"tftp [<interface> <dev>] [<addr>]\n"
diff --git a/common/Makefile b/common/Makefile
index 202c488f16f1..54cb0183d3ca 100644
--- a/common/Makefile
+++ b/common/Makefile
@@ -56,7 +56,7 @@ obj-$(CONFIG_$(PHASE_)BLOBLIST) += bloblist.o
 
 ifdef CONFIG_XPL_BUILD
 ifdef CONFIG_SPL_DFU
-ifneq ($(CONFIG_DFU_OVER_USB)$(CONFIG_SPL_PCI_DFU),)
+ifneq ($(CONFIG_DFU_OVER_USB)$(CONFIG_SPL_DFU_OVER_PCI),)
 obj-y += dfu.o
 endif
 endif
@@ -95,7 +95,7 @@ endif
 obj-y += cli.o
 obj-$(CONFIG_FSL_DDR_INTERACTIVE) += cli_getch.o cli_simple.o cli_readline.o
 obj-$(CONFIG_STM32MP1_DDR_INTERACTIVE) += cli_getch.o cli_simple.o cli_readline.o
-ifneq ($(CONFIG_DFU_OVER_USB)$(CONFIG_PCI_DFU),)
+ifneq ($(CONFIG_DFU_OVER_USB)$(CONFIG_DFU_OVER_PCI),)
 obj-y += dfu.o
 endif
 obj-y += command.o
diff --git a/common/dfu.c b/common/dfu.c
index 2642ec7e05a9..68734c231b82 100644
--- a/common/dfu.c
+++ b/common/dfu.c
@@ -125,7 +125,7 @@ err_detach:
 }
 #endif /* CONFIG_DFU_OVER_USB */
 
-#if CONFIG_IS_ENABLED(PCI_DFU)
+#if CONFIG_IS_ENABLED(DFU_OVER_PCI)
 
 #define DFU_IMAGE_SIZE_LEN	4
 #define MAGIC_WORD_SIZE		4
@@ -256,4 +256,4 @@ int pci_dfu_transfer(int controller_index, bool is_spl)
 
 	return ret;
 }
-#endif /* PCI_DFU */
+#endif /* DFU_OVER_PCI */
diff --git a/common/spl/Kconfig b/common/spl/Kconfig
index 477f6b7195d2..aa181cc16b24 100644
--- a/common/spl/Kconfig
+++ b/common/spl/Kconfig
@@ -1419,7 +1419,7 @@ config SPL_RAM_DEVICE
 	  be already in memory when SPL takes over, e.g. loaded by the boot
 	  ROM.
 
-config SPL_PCI_DFU
+config SPL_DFU_OVER_PCI
 	bool "PCIe boot support"
 	depends on SPL_PCI_ENDPOINT
 	help
diff --git a/common/spl/spl_dfu.c b/common/spl/spl_dfu.c
index ca1694ca93bd..293c0af761b7 100644
--- a/common/spl/spl_dfu.c
+++ b/common/spl/spl_dfu.c
@@ -24,7 +24,7 @@ static int run_dfu(int controller_index, char *interface, char *devstring)
 	if (ret)
 		goto exit;
 
-#ifdef CONFIG_SPL_PCI_DFU
+#ifdef CONFIG_SPL_DFU_OVER_PCI
 	if (spl_boot_device() == BOOT_DEVICE_PCIE) {
 		ret = pci_dfu_transfer(controller_index, true);
 		goto exit;
diff --git a/common/spl/spl_ram.c b/common/spl/spl_ram.c
index a32d97d0974a..d8b71168326e 100644
--- a/common/spl/spl_ram.c
+++ b/common/spl/spl_ram.c
@@ -110,7 +110,7 @@ int spl_ram_load(struct spl_image_info *spl_image, void *buf, size_t size)
 }
 
 #if CONFIG_IS_ENABLED(RAM_DEVICE) || CONFIG_IS_ENABLED(DFU) || \
-	CONFIG_IS_ENABLED(PCI_DFU)
+	CONFIG_IS_ENABLED(DFU_OVER_PCI)
 static int spl_ram_load_image(struct spl_image_info *spl_image,
 			      struct spl_boot_device *bootdev)
 {
@@ -138,7 +138,7 @@ static int spl_ram_load_image(struct spl_image_info *spl_image,
 		spl_dfu_cmd(0, "dfu_alt_info_ram", "ram", "0");
 #endif
 
-#if CONFIG_IS_ENABLED(PCI_DFU)
+#if CONFIG_IS_ENABLED(DFU_OVER_PCI)
 	if (bootdev->boot_device == BOOT_DEVICE_PCIE)
 		spl_dfu_cmd(0, "dfu_alt_info_ram", "ram", "0");
 #endif
@@ -178,7 +178,7 @@ SPL_LOAD_IMAGE_METHOD("RAM", 0, BOOT_DEVICE_RAM, spl_ram_load_image);
 #if CONFIG_IS_ENABLED(DFU)
 SPL_LOAD_IMAGE_METHOD("DFU", 0, BOOT_DEVICE_DFU, spl_ram_load_image);
 #endif
-#if CONFIG_IS_ENABLED(PCI_DFU)
+#if CONFIG_IS_ENABLED(DFU_OVER_PCI)
 SPL_LOAD_IMAGE_METHOD("PCIE", 0, BOOT_DEVICE_PCIE, spl_ram_load_image);
 #endif
 #endif
diff --git a/configs/am64x_evm_a53_defconfig b/configs/am64x_evm_a53_defconfig
index 012c2153ddf9..09c289a62b11 100644
--- a/configs/am64x_evm_a53_defconfig
+++ b/configs/am64x_evm_a53_defconfig
@@ -59,7 +59,7 @@ CONFIG_SPL_PCI_ENDPOINT=y
 CONFIG_SPL_POWER_DOMAIN=y
 CONFIG_SPL_RAM_SUPPORT=y
 CONFIG_SPL_RAM_DEVICE=y
-CONFIG_SPL_PCI_DFU=y
+CONFIG_SPL_DFU_OVER_PCI=y
 # CONFIG_SPL_SPI_FLASH_TINY is not set
 CONFIG_SPL_SPI_FLASH_SFDP_SUPPORT=y
 CONFIG_SPL_SPI_LOAD=y
diff --git a/configs/am64x_evm_r5_defconfig b/configs/am64x_evm_r5_defconfig
index 4b74f7ee242e..3fb6b8f5519c 100644
--- a/configs/am64x_evm_r5_defconfig
+++ b/configs/am64x_evm_r5_defconfig
@@ -53,7 +53,7 @@ CONFIG_SPL_PCI_ENDPOINT=y
 CONFIG_SPL_DM_RESET=y
 CONFIG_SPL_POWER_DOMAIN=y
 CONFIG_SPL_RAM_DEVICE=y
-CONFIG_SPL_PCI_DFU=y
+CONFIG_SPL_DFU_OVER_PCI=y
 # CONFIG_SPL_SPI_FLASH_TINY is not set
 CONFIG_SPL_SPI_FLASH_SFDP_SUPPORT=y
 CONFIG_SPL_SPI_LOAD=y
diff --git a/configs/am69_sk_a72_defconfig b/configs/am69_sk_a72_defconfig
index cf2881258e16..e9b17f819ebc 100644
--- a/configs/am69_sk_a72_defconfig
+++ b/configs/am69_sk_a72_defconfig
@@ -11,7 +11,7 @@ CONFIG_UFS_CADENCE=n
 CONFIG_UFS_TI_J721E=n
 CONFIG_PCI_ENDPOINT=n
 CONFIG_SPL_PCI_ENDPOINT=n
-CONFIG_SPL_PCI_DFU=n
+CONFIG_SPL_DFU_OVER_PCI=n
 
 CONFIG_DEFAULT_DEVICE_TREE="ti/k3-am69-sk"
 CONFIG_OF_LIST="ti/k3-am69-sk"
diff --git a/configs/am69_sk_r5_defconfig b/configs/am69_sk_r5_defconfig
index 166f774aade7..c6cecc3d17da 100644
--- a/configs/am69_sk_r5_defconfig
+++ b/configs/am69_sk_r5_defconfig
@@ -8,7 +8,7 @@ CONFIG_TARGET_J784S4_R5_EVM=y
 CONFIG_MULTIPLEXER=n
 CONFIG_SPL_MUX_MMIO=n
 CONFIG_SPL_PCI_ENDPOINT=n
-CONFIG_SPL_PCI_DFU=n
+CONFIG_SPL_DFU_OVER_PCI=n
 CONFIG_SPL_PHY=n
 
 CONFIG_DEFAULT_DEVICE_TREE="k3-am69-r5-sk"
diff --git a/configs/j742s2_evm_a72_defconfig b/configs/j742s2_evm_a72_defconfig
index 8263ab0bc4aa..bc98d7a8804f 100644
--- a/configs/j742s2_evm_a72_defconfig
+++ b/configs/j742s2_evm_a72_defconfig
@@ -7,7 +7,7 @@ CONFIG_TARGET_J742S2_A72_EVM=y
 
 CONFIG_PCI_ENDPOINT=n
 CONFIG_SPL_PCI_ENDPOINT=n
-CONFIG_SPL_PCI_DFU=n
+CONFIG_SPL_DFU_OVER_PCI=n
 
 CONFIG_DEFAULT_DEVICE_TREE="ti/k3-j742s2-evm"
 CONFIG_SPL_OF_LIST="ti/k3-j742s2-evm"
diff --git a/configs/j742s2_evm_r5_defconfig b/configs/j742s2_evm_r5_defconfig
index 036954b4085d..00874dd4019f 100644
--- a/configs/j742s2_evm_r5_defconfig
+++ b/configs/j742s2_evm_r5_defconfig
@@ -6,7 +6,7 @@ CONFIG_SOC_K3_J784S4=y
 CONFIG_TARGET_J742S2_R5_EVM=y
 
 CONFIG_SPL_PCI_ENDPOINT=n
-CONFIG_SPL_PCI_DFU=n
+CONFIG_SPL_DFU_OVER_PCI=n
 CONFIG_MULTIPLEXER=n
 CONFIG_SPL_MUX_MMIO=n
 CONFIG_SPL_PHY=n
diff --git a/configs/j784s4_evm_a72_defconfig b/configs/j784s4_evm_a72_defconfig
index a5bc48aaafd9..5ecd153da08a 100644
--- a/configs/j784s4_evm_a72_defconfig
+++ b/configs/j784s4_evm_a72_defconfig
@@ -50,7 +50,7 @@ CONFIG_SPL_PCI_ENDPOINT=y
 CONFIG_SPL_DM_RESET=y
 CONFIG_SPL_POWER_DOMAIN=y
 CONFIG_SPL_RAM_DEVICE=y
-CONFIG_SPL_PCI_DFU=y
+CONFIG_SPL_DFU_OVER_PCI=y
 # CONFIG_SPL_SPI_FLASH_TINY is not set
 CONFIG_SPL_SPI_FLASH_SFDP_SUPPORT=y
 CONFIG_SPL_SPI_LOAD=y
diff --git a/configs/j784s4_evm_r5_defconfig b/configs/j784s4_evm_r5_defconfig
index 543d2b25b75c..529a6be8dd6d 100644
--- a/configs/j784s4_evm_r5_defconfig
+++ b/configs/j784s4_evm_r5_defconfig
@@ -53,7 +53,7 @@ CONFIG_SPL_PCI_ENDPOINT=y
 CONFIG_SPL_DM_RESET=y
 CONFIG_SPL_POWER_DOMAIN=y
 CONFIG_SPL_RAM_DEVICE=y
-CONFIG_SPL_PCI_DFU=y
+CONFIG_SPL_DFU_OVER_PCI=y
 # CONFIG_SPL_SPI_FLASH_TINY is not set
 CONFIG_SPL_SPI_FLASH_SFDP_SUPPORT=y
 CONFIG_SPL_SPI_LOAD=y
diff --git a/drivers/dfu/Kconfig b/drivers/dfu/Kconfig
index 0d3a09ac55e0..c37cc86c3294 100644
--- a/drivers/dfu/Kconfig
+++ b/drivers/dfu/Kconfig
@@ -13,7 +13,7 @@ config DFU_OVER_TFTP
 	bool
 	depends on NET
 
-config PCI_DFU
+config DFU_OVER_PCI
 	bool "DFU via PCI endpoint"
 	depends on CMD_DFU
 	depends on PCI_ENDPOINT
diff --git a/include/dfu.h b/include/dfu.h
index 3ca9454e9f94..21508d9b2796 100644
--- a/include/dfu.h
+++ b/include/dfu.h
@@ -449,7 +449,7 @@ static inline void dfu_set_defer_flush(struct dfu_entity *dfu)
  */
 int dfu_write_from_mem_addr(struct dfu_entity *dfu, void *buf, int size);
 
-#if CONFIG_IS_ENABLED(PCI_DFU)
+#if CONFIG_IS_ENABLED(DFU_OVER_PCI)
 /**
  * pci_dfu_transfer() - set up PCI EP controller and perform DFU transfers
  *
-- 
2.34.1

