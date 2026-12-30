Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71FAF606A335
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 05:54:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uxrUUdap;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=ZvcsER+v;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Sk9KdLqv
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 431EA606D7;
	Wed, 30 Dec 2026 05:54:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iP2rFUSCP20d; Wed, 30 Dec 2026 05:54:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org F0DB3606C7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798610056;
	b=ohqlinEgDcjxIf6Fj8mWdMp4AWYRD77jspTy8Sc3rEdhc+BdBMXmt/IvrkxDE4uWebj8
	 7962Gb1BGWFNsLPZizT9xENSiKn8n3lsElwMm/xpHpTn72G2UjhTXX6wpoM/SLEGDbt+r
	 1zPodnG8J3TTEnQQ9Vq5bErjSv8+pIPRkiXTIE8t3ZgW+wWpFroog+TjOSi5ng0YlF1XG
	 Udnu1m/tuKYKqCocX/UEuFaAEL6u9MNOi4pybEw1Ry5x2OzyEiLR1C3iN3BzIwyywRz0C
	 +wRDy5ZugNuzpqbsXd83Py4lhA4JBKLcmoBuYvyXQOfd7CK88N8luUGkjb+Ll3oqKew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798610056;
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
	bh=gdt6oFB62soNoiFCFiJyGKMGK61oVQvNQHDIA/5pgB0=;
	b=drx8YnZUd9IKZ0yvEtuAy+vFpMNZjLVvJ2prpQ7InFVHe8tYkMEDG018vs1kaY0hSJZr
	 oR1921ZxC6TuEHMCI57N8w2hWm+vW9PfCxznM64NDcSv/FRJxzWDAfjpAGYQj0EWmRv7s
	 WSLKpG9dJbn0WAnHz1rSGFHeYtVAvzXAX72mSK2NAI2C7Bdb/kVjV9/2pg35TG9gPp5SV
	 q8wlS/aEDLBaXSDPc6pavaD1Os+54y7457xbOdoZ0wzr7IfAz+kGP2wUAcrnwaxWo4IEG
	 94koey6qV4qUAUwXmCnz5LKUmo10MImPRkpyJtqYoF7fz6dIeLgHQVyVulsuM1DUPxg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=ZvcsER+v;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Sk9KdLqv;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798610056;
	bh=gdt6oFB62soNoiFCFiJyGKMGK61oVQvNQHDIA/5pgB0=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=uxrUUdapiXee0yqWTts9U0P3TKLZ6Eg2Mz0C8AiPAfqkNbYozFaVTp4C6Of9woKy0
	 4z75nDO8ptcL60As4GQDymfRpiqE5yhWjYe/9KTa2I27FceSmrdHDUPBM5oNQxzTnZ
	 Gz/c1X/Rbh2Mdc275K/E63GH1Jg1JSIOM7a7ovovwyO1FiaCV+ubMQ83YoTXDTK3Hw
	 VuRU6J62WS/vbFim9Uh61pFNqYremjnJ7GYb3XkrkkwyuwzJ3RqBzO62aXF6qghjAC
	 zJTxb7DeAEgxeIPmGiMHKNavaqHbBDugIRBcE9G+NRx1OyDIET9dX9MqOa1IOKJaKb
	 gVUQXHVmRLmww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F0DB3606C7;
	Wed, 30 Dec 2026 05:54:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8E5EE3F3
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 05:54:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7495D606D5
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 05:54:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MfG2Y-slt7v0 for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 05:54:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3DB9C606B9
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.154.28
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.154.28;
 helo=mx0b-0002e601.pphosted.com; envelope-from=a-garg7@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256
 header.s=proofpoint-05-2026 header.b=ZvcsER+v; 
 dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=Sk9KdLqv
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com
 [148.163.154.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3DB9C606B9
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 05:54:10 +0000 (UTC)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
 by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BU1eVtI2378554; Tue, 29 Dec 2026 23:54:02 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=gdt6oFB62soNoiFCFiJyGKMGK61oVQvNQHDIA/5pg
 B0=; b=ZvcsER+vfbN/UePT1w77+49cAIkWSJRS1POnxhkIUbXBzx6SH2my4ZRA8
 naPdbjQ5LIZqJ+lc3ubRZnQZQYPut+w3YkzJZOH038zbAsllhpzIRbEdmmwQvgdY
 ejdlx9CDy9u6DXy7qviEkPahVYme7Pil9guapSvC/hq76+OYPF2h/TyM6KGIM7TJ
 g6OReQA1PSqeT7YQ8TTDO3ZfmNKLMnnLOkJQxlCTuBEPK12STm9J7gLB7ePN2hqK
 xwyNXNmPMBFa9SAxs6vTX6uwC8mrb51DCsP/cmfOY7MoU3n7O/KTjWm3cARzSWTO
 jJC2I1E4gFzfA74z4KTUySJIPpRUQ==
Received: from byapr05cu005.outbound.protection.outlook.com
 (mail-westusazon11010035.outbound.protection.outlook.com [52.101.85.35])
 by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jvqtus274-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 29 Dec 2026 23:54:01 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gdt6oFB62soNoiFCFiJyGKMGK61oVQvNQHDIA/5pgB0=;
 b=Sk9KdLqv3rm09scUlXjyngglQvm49pu1E2plEQ+MG7XUfKMdmGpGKtsOVpH8IB7dDKuwyFxUdzawdOzW4mCTsjPydVSrmup23U6v9BzaFNpgPxVNM7BoQAK7t5PKY1VsZkBqrPQPnr2sJWlADsL7o+9bCZ8t5yW6EDguSTn79k4=
Received: from CH0PR13CA0016.namprd13.prod.outlook.com (2603:10b6:610:b1::21)
 by SJ0PR10MB6327.namprd10.prod.outlook.com (2603:10b6:a03:44d::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Wed, 30 Dec
 2026 05:53:41 +0000
Received: from DS2PEPF00007105.namprd05.prod.outlook.com
 (2603:10b6:610:b1:cafe::98) by CH0PR13CA0016.outlook.office365.com
 (2603:10b6:610:b1::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Wed, 30
 Dec 2026 05:53:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 DS2PEPF00007105.mail.protection.outlook.com (10.167.23.68) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 05:53:40 +0000
Received: from DLEE207.ent.ti.com (157.170.170.95) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 29 Dec
 2026 23:53:31 -0600
Received: from DLEE201.ent.ti.com (157.170.170.76) by DLEE207.ent.ti.com
 (157.170.170.95) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 29 Dec
 2026 23:53:31 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE201.ent.ti.com
 (157.170.170.76) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 29 Dec 2026 23:53:31 -0600
Received: from a0507033-hp.dhcp.ti.com (a0507033-hp.dhcp.ti.com [10.24.68.129])
 by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BU5qpks2082048;
 Tue, 29 Dec 2026 23:53:25 -0600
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
Subject: [PATCH v2 6/6] doc: board: ti: Update PCIe boot documentation
Date: Wed, 30 Dec 2026 11:22:50 +0530
Message-ID: <20261230055250.948122-7-a-garg7@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230055250.948122-1-a-garg7@ti.com>
References: <20261230055250.948122-1-a-garg7@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00007105:EE_|SJ0PR10MB6327:EE_
X-MS-Office365-Filtering-Correlation-Id: f72ab5c9-400c-4bca-30cc-08df6639418a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|36860700016|7416014|82310400026|261223233116899003|22082099003|18002099003|921020|10067099003|261022105027099003|261022115727099003|261026140227099003|261022075727099003|261028144727099003|261021123027099003|261026121527099003|261021121427099003|261102123227099003|261009223027099003|6133799003|56012099006;
X-Microsoft-Antispam-Message-Info: Oca+VovwzRE6BjpCF93UohuL0vR/VjsYpGyRjwhLY5y/N4U4fYTPyr53BX8v1sHh51KbelEJlzB/W1zDHoYXalj+29vlCvWb2h3ZtXaNdZyJFwQAyqVF8knmh+4hE8Wik5jwgHF+RDQOzunxTJNe4/EEaQGIqFkjkjptu6SiQvr/RkpMYdmiK8tVBgHI/QGy3UcJhci8vYPKE2Xl9gk8cXwGrOO/v0ObhkRnzxGdpIdrvANR3KV9BmTfTh9y/3ZFBYmPgZZo25INwvfKWiaT6DZVaQvTxog499g7dykXGr4oTv0sCo4C408KBi30K6ksmpUpIofnnXxeYD6ceEZ+BsJRgaiMi1MSu+uKH9sokITEhGbayoEk9TAi7AERHUn7sE1XmfTMoH1sPnb+MA80R1tITtToFNIo30qPGHm0c98Mgx61CCc4HGUHkAUKUr/qWFj9LnEogqaqH5q4vvp4OiqFQnzjW7N2iD6bXby62KormUw4shYxAjgelj2oZTnzCDMmFYymBFUHZ8y3KSZMbDbQXcOj675pgFGVDGniuG58mLri3fZa8byV75hrXzuX74ahZ68y9bR78ni633n22flOgWwN8pzDXphlJfAH36BfI2mx1VxOT5z6nO6xGUmj/6iPpJFidn0vYwjwH27xHgY5WOPrS97YUvpEU6f3Ph60ZAeK9DBZfA1DiYL7tOoGBP9a8Ef5KXNrKLlW13w/JEEAoM5dMcpICDzl4cq6La9VLaDMx4ptIA0CAc6cmZi2
X-Forefront-Antispam-Report: CIP:198.47.23.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:lewvzet200.ext.ti.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(36860700016)(7416014)(82310400026)(261223233116899003)(22082099003)(18002099003)(921020)(10067099003)(261022105027099003)(261022115727099003)(261026140227099003)(261022075727099003)(261028144727099003)(261021123027099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: kb/RQBFstQjBJGHGZCdnespGxlkXJRepybXBEEPmEd7seqC0Ae2T0GiSNPppgY/JLJkzNTQW9KUdvWGAKTWGRIjp4bdvdYblMP5iaoqj8pEVePG1uQWF2ihBAV0XJUEXPUBSjFZvyj4jZXLzj0sjYEG9sctgo4b+UG/jfk6yl5fm0UlXZZ0FRIRhKSIoX50T+gX/7RgHXMtp+sunhXXugrPrw5cNYhYFcOrgVajN4iqrMVAaWkTI6Co7TC6DYNFeOp1TJeMdVE/snpeUi8TLHGtneaI85hFYIETwL0AxUdJYOGxFtUS/KoB0qjNi69WBxtE5O/o+SoAw/0hOWPnNTgZEL0QTFm7NaFFPeygMklYHXLYmQN77lXKeyvvojOe6Jb6+M9xPMXaQz6b73/ObhufPN8dOIgleIxuTC6X+2IxphyyOjAJAWVs8rQR3OGGm
X-Exchange-RoutingPolicyChecked: lfiFPAJMjQSEytOisZOPAv7YONXpmCQ/j+MYZnk+XmQs6Ks/wmkQzv/x2iSE7wxRLKBXZLKK5wp/9I1hwiI2z7gQKHxlR2hnwIixXKrKcPm+RIPPMo/jJ3dhTml/c27LBwSWDZR7z1DKv/q5qpzsh2yx1WRQOQTeoF+FkyKRsUqIowZUup1MG80uPCRmv8Zg5/KvaQGPhty72hF7bU1pUYndPu1mnj/MmDcwUaLydY69MXclH2CX7spcDPf1ZZl3SNgvESsnAG4zmovcbAMYWSthPKGNYX3wK7nkPdDZgzp9PaE1kLV20RSxzpQkmZjThsQZO8d3jxeekQ0whn4Hlg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 05:53:40.7690 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f72ab5c9-400c-4bca-30cc-08df6639418a
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.23.194];
 Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00007105.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB6327
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyMyBTYWx0ZWRfX3F8qCRup8BcB
 L2/ml/5DrxoWMn4y0nuJz2WCnGw4Xe9aaYnr+xilcvMQMVlakpO3sc+sWaRWZlYbpCkMOpMH8Yg
 A/vhGnSvEHviWpbzAHRai272Q6dv32PF1OzXWbPepR71qvlxG8dOp0AT7fjNH6wB0Wz5/szesyH
 80b7d2zSEZ8oF8UYmTLvsL3wVfwE8+CHxJpxMPkYvqJMWP7xGkE26bIiwO8HlCfb0ddUakqpoBQ
 W5+OpGM6fv5GR1O6MzPZ7PVFPAbDOaCF0h4NLq9zGdQZ7MSaHErnUmeeUfcd6TWnX74FZ4fbdNx
 TGQoJ4gPLPnbe41bEcQBvJffpGrPFkYAoUl+r6ai5xL2EGOIBiP7DcuBehS13dSMt03mGHDSyH/
 iWQRG2Uea2Hy1SnKorbrbr5X64vsObP8uoeuASfeC08Mr07iEEv3HrGSqY8DhTxAsQ7VhrnnRq1
 LanpYU+cWJ4XnrybeFw==
X-Proofpoint-ORIG-GUID: c7W7tF5CUoHpEpbPcGMhlYHvicPDZ6PD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyMyBTYWx0ZWRfX7ckbV98yjvo+
 j+VexJlt+h5dguyLCmFdHiZCt08uBVaWSOxFtvpKKymfEd8ZFlYp50Jw+bOb7TSuLpda6pM5yMz
 dgGsVrvc5dTMEp1H/wNNrWcCJElqHzk=
X-Authority-Analysis: v=2.4 cv=Jb4pPkKV c=1 sm=1 tr=0 ts=6b349c79 cx=c_pps
 a=pHgAWWeLuDyFdJvI4ceQVA==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8 a=e8HXQUctdI4ir-aHip8A:9
X-Proofpoint-GUID: c7W7tF5CUoHpEpbPcGMhlYHvicPDZ6PD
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

As the PCI DFU implementation for the SPL stage have been refactored,
update the CONFIG names and the sample host program in correspondance
to the code changes.

Signed-off-by: Aksh Garg <a-garg7@ti.com>
---
 doc/board/ti/am64x_evm.rst           |   8 +-
 doc/board/ti/j784s4_evm.rst          |   9 +-
 doc/board/ti/k3-pcie-boot-common.rst | 164 ++++++++++++++++-----------
 3 files changed, 107 insertions(+), 74 deletions(-)

diff --git a/doc/board/ti/am64x_evm.rst b/doc/board/ti/am64x_evm.rst
index a8c2c7f03dfc..eed32378768c 100644
--- a/doc/board/ti/am64x_evm.rst
+++ b/doc/board/ti/am64x_evm.rst
@@ -260,10 +260,10 @@ Endpoint Configuration
 The following configuration options are enabled by default in
 ``am64x_evm_r5_defconfig`` and ``am64x_evm_a53_defconfig``:
 
-- ``CONFIG_SPL_PCI_DFU_BAR_SIZE``: Size of the PCIe BAR for DFU/boot image download
-- ``CONFIG_SPL_PCI_DFU_VENDOR_ID``: PCIe vendor ID advertised by the endpoint
-- ``CONFIG_SPL_PCI_DFU_DEVICE_ID``: PCIe device ID advertised by the endpoint
-- ``CONFIG_SPL_PCI_DFU_BOOT_PHASE``: Current boot phase indicator for Root Complex
+- ``CONFIG_PCI_DFU_BAR_SIZE``: Size of the PCIe BAR for DFU/boot image download
+- ``CONFIG_PCI_DFU_VENDOR_ID``: PCIe vendor ID advertised by the endpoint
+- ``CONFIG_PCI_DFU_DEVICE_ID``: PCIe device ID advertised by the endpoint
+- ``CONFIG_PCI_DFU_MAGIC_WORD``: Magic word written by Root Complex to signal image transfer completion
 
 By default, PCIe Root Complex mode is enabled in the device tree. For PCIe Boot,
 build the Bootloaders with the following content added to ``k3-am642-evm-u-boot.dtsi``:
diff --git a/doc/board/ti/j784s4_evm.rst b/doc/board/ti/j784s4_evm.rst
index d058032069bb..68f482e3afe8 100644
--- a/doc/board/ti/j784s4_evm.rst
+++ b/doc/board/ti/j784s4_evm.rst
@@ -365,11 +365,10 @@ Endpoint Configuration
 The following configuration options are enabled by default in
 ``j784s4_evm_r5_defconfig`` and ``j784s4_evm_a72_defconfig``:
 
-- ``CONFIG_SPL_PCI_DFU_BAR_SIZE``: Size of the PCIe BAR for DFU/boot image download
-- ``CONFIG_SPL_PCI_DFU_VENDOR_ID``: PCIe vendor ID advertised by the endpoint
-- ``CONFIG_SPL_PCI_DFU_DEVICE_ID``: PCIe device ID advertised by the endpoint
-- ``CONFIG_SPL_PCI_DFU_MAGIC_WORD``: Magic word written by Root Complex to signal image transfer completion
-- ``CONFIG_SPL_PCI_DFU_BOOT_PHASE``: Current boot phase indicator for Root Complex
+- ``CONFIG_PCI_DFU_BAR_SIZE``: Size of the PCIe BAR for DFU/boot image download
+- ``CONFIG_PCI_DFU_VENDOR_ID``: PCIe vendor ID advertised by the endpoint
+- ``CONFIG_PCI_DFU_DEVICE_ID``: PCIe device ID advertised by the endpoint
+- ``CONFIG_PCI_DFU_MAGIC_WORD``: Magic word written by Root Complex to signal image transfer completion
 
 By default, PCIe Root Complex mode is enabled in the device tree. For PCIe Boot,
 build the Bootloaders with the following content added to k3-j784s4-evm-u-boot.dtsi:
diff --git a/doc/board/ti/k3-pcie-boot-common.rst b/doc/board/ti/k3-pcie-boot-common.rst
index 9494be7882de..8eddcb43511e 100644
--- a/doc/board/ti/k3-pcie-boot-common.rst
+++ b/doc/board/ti/k3-pcie-boot-common.rst
@@ -29,7 +29,7 @@ The following steps describe the process of booting the EVM over PCIe:
    .. prompt:: bash
 
       tiboot3_bar_address="0x$(lspci -D -nnvv | awk '/^[0-9a-fA-F]{4}:/ {bdf=$1; ram=($0 ~ /RAM memory/ || $0 ~ /Memory controller/)} ram && /Region [1]+:/ {print bdf, $0}' | cut -d ' ' -f 6)"
-      sudo ./pcie_boot_util <platform> ${tiboot3_bar_address} tiboot3.bin
+      sudo ./pcie_boot_util <platform> ${tiboot3_bar_address} tiboot3.bin tiboot3.bin
 
    .. note::
 
@@ -64,7 +64,7 @@ The following steps describe the process of booting the EVM over PCIe:
    .. prompt:: bash
 
       tispl_bar_address="0x$(lspci -D -nnvv | awk '/^[0-9a-fA-F]{4}:/ {bdf=$1; ram=($0 ~ /RAM memory/ || $0 ~ /Memory controller/)} ram && /Region [0]+:/ {print bdf, $0}' | head -n1 | cut -d ' ' -f 6)"
-      sudo ./pcie_boot_util <platform> ${tispl_bar_address} tispl.bin
+      sudo ./pcie_boot_util <platform> ${tispl_bar_address} tispl.bin tispl.bin
 
 7. After ``tispl.bin`` is processed, the PCIe link will go down again. Remove
    and rescan the PCIe device:
@@ -79,7 +79,7 @@ The following steps describe the process of booting the EVM over PCIe:
    .. prompt:: bash
 
       uboot_bar_address="0x$(lspci -D -nnvv | awk '/^[0-9a-fA-F]{4}:/ {bdf=$1; ram=($0 ~ /RAM memory/ || $0 ~ /Memory controller/)} ram && /Region [0]+:/ {print bdf, $0}' | head -n1 | cut -d ' ' -f 6)"
-      sudo ./pcie_boot_util <platform> ${uboot_bar_address} u-boot.img
+      sudo ./pcie_boot_util <platform> ${uboot_bar_address} u-boot.img u-boot.img
 
 9. After ``u-boot.img`` is successfully loaded, the boot process is complete
    and endpoint should boot till U-Boot prompt.
@@ -98,120 +98,154 @@ images to the endpoint:
 
 .. code-block:: c
 
+   /*
+    * pcie_boot_util.c - Host-side utility to send bootloader images to a
+    * PCIe endpoint for PCIe boot.
+    *
+    * Usage:
+    *   pcie_boot_util <platform> <bar_address> <alt_name> <image_file>
+    *
+    *   platform    - Target platform
+    *   bar_address - The base address of the BAR to which the image will be transferred.
+    *   alt_name    - DFU alternate name matching an entry in "dfu_alt_info" on the target.
+    *   image_file  - Path to the image file to send.
+    */
+
    #include <stdio.h>
    #include <stdlib.h>
+   #include <stdint.h>
+   #include <string.h>
    #include <fcntl.h>
-   #include <sys/mman.h>
    #include <unistd.h>
-   #include <string.h>
+   #include <sys/mman.h>
 
-   #define MAP_SIZE 0x400000
+   #define MAP_SIZE         0x400000
+
+   #define ALT_NAME_SIZE    32
+   #define IMAGE_SIZE_LEN   4
+   #define MAGIC_WORD_SIZE  4
+   #define CTRL_SIZE        (ALT_NAME_SIZE + IMAGE_SIZE_LEN + MAGIC_WORD_SIZE)
+
+   #define PCI_DFU_MAGIC_WORD  0xdeadbeef
 
-   /*
-    * platform: Target platform
-    * bootloader_file: Path to the bootloader image (tiboot3.bin, tispl.bin and u-boot.img)
-    * bootloader_mem: Memory allocated in RAM for reading the bootloader image file
-    * bar_address: Address of BAR to which bootloader image will be written
-    * bar_map_base: Mapping of the BAR Base Address for the program
-    * load_address: Address in SRAM/DDR where bootloader is being transferred
-    * transfer_completion_offset: Offset in BAR region to write to notify completion of transfer
-    * magic_word: Magic word to notify completion of tiboot3.bin transfer to Boot ROM
-    * use_magic_word: Flag to indicate if Magic Word has to be written
-    * fd_mem: File descriptor for opening /dev/mem
-    * fptr: File pointer for bootloader image in filesystem
-    * file_size: Size of bootloader image
-    * i: Iterator used during bootloader image transfer
-    */
    int main(int argc, char *argv[])
    {
-      off_t bar_address, load_address, transfer_completion_offset;
-      const char *platform, *bootloader_file;
-      unsigned char *bootloader_mem;
-      int fd_mem, i, use_magic_word;
-      unsigned int magic_word;
+      volatile uint32_t *magic_word_ptr, *image_size_ptr;
+      const char *platform, *alt_name, *image_file;
+      unsigned long bar_address, magic_word_offset;
+      unsigned int magic_word, platform_magic_word;
+      int fd_mem, i, use_platform_magic_word;
+      volatile char *alt_name_buf;
+      unsigned char *image_mem;
       void *bar_map_base;
       long file_size;
       FILE *fptr;
 
-      if (argc != 4) {
-          printf("Usage: %s <platform> <bar_address> <bootloader_file>\n", argv[0]);
-          printf("platform: am64x or j784s4\n");
-          return 0;
+      if (argc != 5) {
+         printf("Usage: %s <platform> <bar_address> <alt_name> <image_file>\n", argv[0]);
+         printf("platform: am64x or j784s4\n");
+         return 0;
       }
 
       platform = argv[1];
       bar_address = strtoul(argv[2], NULL, 16);
-      bootloader_file = argv[3];
+      alt_name = argv[3];
+      image_file = argv[4];
 
       printf("Platform: %s\n", platform);
-      printf("Bootloader File: %s\n", bootloader_file);
       printf("BAR Address: 0x%lx\n", bar_address);
+      printf("Alt Name: %s\n", alt_name);
+      printf("Image File: %s\n", image_file);
 
-      if (!strcmp(bootloader_file, "tiboot3.bin")) {
+      if (strlen(alt_name) >= ALT_NAME_SIZE) {
+         printf("alt_name too long (max %d chars)\n", ALT_NAME_SIZE - 1);
+         return -1;
+      }
+
+      if (!strcmp(alt_name, "tiboot3.bin")) {
           if (!strcmp(platform, "j784s4")) {
-              transfer_completion_offset = 0xF3FE0;
-              load_address = 0x41C00000;
-              magic_word = 0xB17CEAD9;
-              use_magic_word = 1;
+              magic_word_offset = 0xF3FE0;
+              magic_word = 0x41C00000;
+              platform_magic_word = 0xB17CEAD9;
+              use_platform_magic_word = 1;
           } else if (!strcmp(platform, "am64x")) {
-              transfer_completion_offset = 0x1BCFE0;
-              load_address = 0x70000000;
-              use_magic_word = 0;
+              magic_word_offset = 0x1BCFE0;
+              magic_word = 0x70000000;
+              use_platform_magic_word = 0;
           } else {
               printf("Unsupported platform: %s\n", platform);
               return 0;
           }
       } else {
-          transfer_completion_offset = MAP_SIZE - 0x4;
-          load_address = 0xDEADBEEF;
-          use_magic_word = 0;
+          magic_word_offset = MAP_SIZE - MAGIC_WORD_SIZE;
+          magic_word = PCI_DFU_MAGIC_WORD;
+          use_platform_magic_word = 0;
       }
 
       fd_mem = open("/dev/mem", O_RDWR | O_SYNC);
       if (fd_mem == -1) {
-          printf("failed to open /dev/mem\n");
-          return -1;
+         printf("failed to open /dev/mem\n");
+         return -1;
       }
 
-      bar_map_base = mmap(0, MAP_SIZE, PROT_READ | PROT_WRITE, MAP_SHARED, fd_mem, bar_address);
+      bar_map_base = mmap(0, MAP_SIZE, PROT_READ | PROT_WRITE, MAP_SHARED,
+                          fd_mem, bar_address);
       if (bar_map_base == (void *)-1) {
-          printf("failed to map BAR\n");
-          return -1;
+         printf("failed to map BAR\n");
+         return -1;
       }
 
-      fptr = fopen(bootloader_file, "rb");
+      fptr = fopen(image_file, "rb");
       if (!fptr) {
-          printf("failed to read bootloader file\n");
-          return -1;
+         printf("failed to read image file");
+         return -1;
       }
 
       fseek(fptr, 0, SEEK_END);
       file_size = ftell(fptr);
       rewind(fptr);
 
-      bootloader_mem = (unsigned char *)malloc(sizeof(char) * file_size);
-      if (!bootloader_mem) {
-          printf("failed to allocate local memory for bootloader file\n");
-          return -1;
+      if (file_size > MAP_SIZE - CTRL_SIZE) {
+         printf("error: image size %ld exceeds max allowed %ld bytes\n",
+                file_size, (long)(MAP_SIZE - CTRL_SIZE));
+         return -1;
       }
 
-      if (fread(bootloader_mem, 1, file_size, fptr) != file_size) {
-          printf("failed to read bootloader file into local memory\n");
-          return -1;
+      image_mem = (unsigned char *)malloc(file_size);
+      if (!image_mem) {
+         printf("failed to allocate memory for image\n");
+         return -1;
       }
 
-      for (i = 0; i < file_size; i++) {
-          *((char *)(bar_map_base) + i) = bootloader_mem[i];
+      if (fread(image_mem, 1, file_size, fptr) != file_size) {
+         printf("failed to read image file into memory\n");
+         return -1;
       }
 
-      *(unsigned int *)(bar_map_base + transfer_completion_offset) = (unsigned int)(load_address);
+      alt_name_buf   = (volatile char *)bar_map_base + MAP_SIZE - CTRL_SIZE;
+      image_size_ptr = (volatile uint32_t *)((char *)bar_map_base + MAP_SIZE -
+                                    IMAGE_SIZE_LEN - MAGIC_WORD_SIZE);
+      magic_word_ptr = (volatile uint32_t *)((char *)bar_map_base +
+                                             magic_word_offset);
+
 
-      if (use_magic_word) {
-          *(unsigned int *)(bar_map_base + transfer_completion_offset + 4) = magic_word;
-          printf("Magic word written for Boot ROM\n");
+      for (i = 0; i < file_size; i++)
+         *((char *)bar_map_base + i) = image_mem[i];
+
+      for (i = 0; alt_name[i] && i < ALT_NAME_SIZE - 1; i++)
+         alt_name_buf[i] = alt_name[i];
+
+      *image_size_ptr = (uint32_t)file_size;
+      *magic_word_ptr = magic_word;
+
+      if (use_platform_magic_word) {
+          *(unsigned int *)(bar_map_base + magic_word_offset + 4) = platform_magic_word;
+          printf("Platform magic word written for Boot ROM\n");
       }
 
-      printf("Transferred %s to Endpoint\n", bootloader_file);
+      printf("Transferred %s (%ld bytes) as alt '%s' to endpoint\n",
+             image_file, file_size, alt_name);
+
       return 0;
    }
 
-- 
2.34.1

