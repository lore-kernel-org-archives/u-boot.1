Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC16606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 13:49:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=inBeWpqo;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=KsAI6wcM;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=MxSA5e9U
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 469BC80BAA;
	Thu, 31 Dec 2026 13:49:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7QF9epHESsr0; Thu, 31 Dec 2026 13:49:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8327D80BA6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798724990;
	b=EyW8HdotfINGmBeeM1lGEKAbEGDV+bV2CiQnEaQaO5/6nlk0djyM2r3Oqg2i8MdVCYfV
	 +y/1W5C/xMpbiTUqY0cz6LVQhNiAjlPd6HetJzYjRzsHIzbHb98mp+fOn4lsawO1Yi9zp
	 O6hOOPLnY8e50uAyPHHeASt4qwb6IRy3PNcHXBmBD8FVPTccxUKnAbdAw4PZH7qw9vVuo
	 NMnuOArGcWaTAD4B55TWCfwk5KYXBGRIzPWGN1MGrdMOf6xkw75Zz7B2G4bR9IkPvOGOP
	 9X5IN8flCF2Mbi3IbuM4ZBXIgZ13Il07Cy66++VnEsPEPoe5VKkwJ/UXxl/GHvdnrEg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798724990;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=j2gUu4K/wsBh84wuxMgdqNL3iUXv7u5rIGQcm4+VALk=;
	b=cp/PYVWubGqBCACYENfbAVeEj3dpOMMt1679a0NWMYPV35Eo0824BLb9JLcHQOssLRLE
	 BtPdUgVgz23a2/ZWGwu7O+EjR+7wAKtHiM3zMNic/pGU8mcXqoaynzAjASJMVRTJNXFLE
	 QbFclUp/rHqQnIcSUXmdZLyre3HVqsZfOxyaL+Q4o6PLfgQFkOqkUnoXQCfAOgKLf+5tG
	 qh2+toVnsZ4Kv9wIiPkDzZnfrGNcqXP8Lo2uO//mMxNEhwn4YWzFnVr3YDfvpKEYRJ21j
	 mS/e+V+l2TqUYusc6Pg5X1m5KILrwEEHmcHnr5OvwjnqTcmnIlHK4+Krd1n52TOnwjQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798724990;
	bh=j2gUu4K/wsBh84wuxMgdqNL3iUXv7u5rIGQcm4+VALk=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=inBeWpqoaxFQWT7dGMuYQgHV/8ohcJD4IMzJa18IRiDbixrVLLpqvCi2JRz1xh6lt
	 Cw7DwuUTy8o+CMujJPjthtOb/eMf7AqatrdypXt4B5c1D+Eml/WAytqP3bEm78j5bn
	 ODrMf1LCRr+wysUF37g9CxD8H+GF71gohPv/85IycEfr2V/z9BbVohKsudrHY6K5Za
	 3e+auxXa0e8ALMGqNE0YYt5sXor9DiMixa0b9xoqk6mMVG5ANpXO6Q+hRwKeDeShRg
	 6dA9gnu9gXL7BgeNv3PcD2JGGTgwL71J8KBldcqRkmGlhaujGaMd+i7q90jsF2ac/X
	 sRDk3hzlzTafg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8327D80BA6;
	Thu, 31 Dec 2026 13:49:50 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0BD453D9
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 10:30:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id F14EC60710
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 10:30:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GT8jGrwlnIOG for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 10:30:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7B435606EC
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.154.28
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.154.28;
 helo=mx0b-0002e601.pphosted.com; envelope-from=danishanwar@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=KsAI6wcM; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=MxSA5e9U
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com
 [148.163.154.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7B435606EC
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 10:30:37 +0000 (UTC)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
 by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BV78eCh1512487; Thu, 31 Dec 2026 04:30:35 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=j2gUu4K/wsBh84wuxMgdqNL3iUXv7u5rIGQcm4+VA
 Lk=; b=KsAI6wcMtkP+OAKiTrYV+8E5/G8832HyOt80EN50xRISR51n+ht3MaT+V
 OK1/Eu5mqKeAG6Hf1zxr2cAmFzuX4tgMYVpkrJd0VSOZzH/+e9Y5ueRCMt4VgIp1
 L8yk2LM+OkjtF0jwI8nYdNNVXHYrrCYEsUZLUlHgqw+3DeiMI7qeBKgOwvFWv3Ay
 EUXKj154NU/krgpmg90gpMsgp+rAtAz7Cf7Pps/FyOXlBWz5fIuPeb2ooBQRABU5
 kgyWv4vlKBJDdHBefvi+y3SeXyIxr8NEdl1DhrhvWsLN+F3BK95k8/A+FB+NiRzL
 5mkb59a55V+Z6r5kUXSi4wlZH3ovg==
Received: from bn8pr05cu002.outbound.protection.outlook.com
 (mail-eastus2azon11011006.outbound.protection.outlook.com [52.101.57.6])
 by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jwc0bj0av-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 31 Dec 2026 04:30:34 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j2gUu4K/wsBh84wuxMgdqNL3iUXv7u5rIGQcm4+VALk=;
 b=MxSA5e9U5YBSU1eNAAfuu1wtJHo0ncjnoc+W9CByNlPvkJqDf9U/y1g2Zeerg5BBTIHQNbZZFxgyu9yHpmCe8pGXVqS+Q0DdXxwYzaa8BCIwShZ5x2zuvdag4I+eavkrewJY0InCYxO9snBnRDjZ4wFZgQQV5XSavqefTNPgrr0=
Received: from BY3PR03CA0028.namprd03.prod.outlook.com (2603:10b6:a03:39a::33)
 by IA4PR10MB8517.namprd10.prod.outlook.com (2603:10b6:208:56e::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 10:30:29 +0000
Received: from BY1PEPF000264B1.namprd02.prod.outlook.com
 (2603:10b6:a03:39a:cafe::6) by BY3PR03CA0028.outlook.office365.com
 (2603:10b6:a03:39a::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 31 Dec 2026 10:30:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BY1PEPF000264B1.mail.protection.outlook.com (10.167.242.117) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.2 via Frontend Transport; Thu, 31 Dec 2026 10:30:29 +0000
Received: from DLEE203.ent.ti.com (157.170.170.78) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 31 Dec
 2026 04:30:10 -0600
Received: from DLEE211.ent.ti.com (157.170.170.113) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 31 Dec
 2026 04:30:10 -0600
Received: from fllvem-mr07.itg.ti.com (10.64.41.89) by DLEE211.ent.ti.com
 (157.170.170.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 31 Dec 2026 04:30:10 -0600
Received: from lelv0854.itg.ti.com (lelv0854.itg.ti.com [10.181.64.140])
 by fllvem-mr07.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BVAU9IV2317188;
 Thu, 31 Dec 2026 04:30:09 -0600
Received: from localhost (danish-tpc.dhcp.ti.com [10.24.73.69])
 by lelv0854.itg.ti.com (8.14.7/8.14.7) with ESMTP id 6BVAU8XM017721;
 Thu, 31 Dec 2026 04:30:09 -0600
From: MD Danish Anwar <danishanwar@ti.com>
To: Tom Rini <trini@konsulko.com>, Ilias Apalodimas
 <ilias.apalodimas@linaro.org>, Vaishnav Achath <vaishnav.a@ti.com>, "Jayesh
 Choudhary" <j-choudhary@ti.com>, Marek Vasut <marek.vasut+usb@mailbox.org>,
 "MD Danish Anwar" <danishanwar@ti.com>, Bryan Brattlof <bb@ti.com>
CC: <u-boot@lists.u-boot-project.org>, <n-francis@ti.com>
Subject: [PATCH 1/2] arm: k3: am64x: Add AM642_EVM_USB_MSC to use USB0 as host
 in U-Boot
Date: Thu, 31 Dec 2026 16:00:03 +0530
Message-ID: <20261231103004.1001610-2-danishanwar@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261231103004.1001610-1-danishanwar@ti.com>
References: <20261231103004.1001610-1-danishanwar@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF000264B1:EE_|IA4PR10MB8517:EE_
X-MS-Office365-Filtering-Correlation-Id: a9907d9e-99be-4347-5375-08df6729179e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|261223233116899003|1800799024|23010399003|82310400026|376014|18002099003|22082099003|10067099003|261022115727099003|261022075727099003|261009223027099003|261021121427099003|261021123027099003|261102123227099003|56012099006;
X-Microsoft-Antispam-Message-Info: s2o39oKgl7riFLNXRXvaOUb4rzBM+GBh04Pl+RkWGaJ7ugmgirDmChHhUt3of+IAjlAkLi6OuyJZYGGmtl2K9aCpi7XSFCJe7pfRREgaeiqU+pUg/0D30ifsEvZgmE00FVQ//Hg4615QKMmvC/ym9AyvyPH/GgU4R0D4a/gDOM2KlspfPVcDPgdI0zaQczThRcUL3U7Hy9Mys+LXmcocb+Edxvjjew8QOBEarEtBcZP80LkTl/ZksWwQu1Trcy3igPxnrKlNaOP4ozVhnN07hK+wAgwAcC7zPk6Z+iS6Kb5rWb4uZEugbG075GDJeaA0T7MW4zCm/FbrPTYFeKc4c6W3icRPuucTRibw3JSgU71Pf0ryOYq8afIi3D8hsdgULXVVnhvjBIKEoLd5NjGVKJUUxH6rWKF44NhFlXAv0J8QaoNqIMJxISUyfP2XiKxKp/wHwlkknssEwFya2yDendE569x4usTvHDGWabIl7NruwAsbw5NPr+bTrGkrgJvBydgJCWdbigI+TZJG/PmPMXLLkLWr51pm5NmTXl8Rw0v2m8WWxK4/KGqoFJd1tJzROanUoLErpT+GJL3KKPnIMuvZUqWBrkMSYPsDYaAMQYupL6l3U+lNNd2Io+pg+l6NxXDK5Tl7QkFSlgXG5tVpuQfQ8tOCBy/XMoMYoIzqAkwg+w9EIPY0bov5SqxAqnG3b9jaAGFOT8cnmtgcRL3DEQ==
X-Forefront-Antispam-Report: CIP:198.47.23.195; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:lewvzet201.ext.ti.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(36860700016)(261223233116899003)(1800799024)(23010399003)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(261022115727099003)(261022075727099003)(261009223027099003)(261021121427099003)(261021123027099003)(261102123227099003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1fclXSzfUDGK6PBOGUdI1TtRoy/we2/XQ69r2Vz38TcgTfZw4fh5TU0993ioYHd4pecOCIqiv4fMUBukq3En9c0uAa4CTLwhluxEnTIyfbP+NbWbg5e/wZ4kPdo/lOewQ43uJIzlWKH14mxdP+dQBbx7OXs64ELQblwRcyaFqlXCfE6D7pXsScOtJymSNM/p59vhCdmgizDEc3hoSmVQA3YhNBezq0kxS0V4QwdCJW78JcWkIklLiEzYqTauHcS32xLZ2cJp34nkSOiTz26r7hEruWyP+IGc6kAafhOz0vRa41SxsiNIc8uAWo64OEbCuJ3VME5TFsSM/jpkk1n9ysGMzYOidEglWZPVFJyXzUkdx/Hnwls84PzKG0Ao2VSTD9uDl3RrpVUVR+YsdgYJodlPL/qNiH7b0/uII0x1ksyG26z0UlW7ukdXJtwrCzPD
X-Exchange-RoutingPolicyChecked: cdIAAaKz+sehgSZ9O7dGc2n7ho4TWauRGzZn5WgmF490o4kHyd+32MEDm3Sn8uVDMHp4FOnXtJ1je8dVIL9YcVyUIeDEvztxlOPpbkAYNEiaU1fWwRa7x0Lyw2ba3B7QQC2ZK+QYTzUKH0h4uD6jPx7F7h8Lqjyq6rA6nOtg/G0QA1u03I1nwwEQANroGjTF4C/XX9yRZ8SKf0SpYaJlhlsK7/Kyv2LTCget/zg70zCKU4CLSw+svZsjzLYqf9g9DMCvkOXRRGqYunHVdAJkG4/xUI5J479LaSlCDmU0g329I2MVkC26FY1Lpu6sI2ohFMyfX492qr680L4njIRKWg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 10:30:29.6159 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a9907d9e-99be-4347-5375-08df6729179e
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.23.195];
 Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF000264B1.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR10MB8517
X-Proofpoint-GUID: wes7pnTMMshlfw_RKdK3yfpXRtPmcR1s
X-Proofpoint-ORIG-GUID: wes7pnTMMshlfw_RKdK3yfpXRtPmcR1s
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0MSBTYWx0ZWRfXz0GrJMANgCcV
 6m8yxPw4aUJXR+qqwaub8oZoPl+4YqWftN3WKUMHMdcUpS97a5eafB3tnBr0lm1qyTy6rnj2IbF
 O0+qqXLAFqTouQQWsvzgIbIE5ZSXSVI=
X-Authority-Analysis: v=2.4 cv=ELKTQFZC c=1 sm=1 tr=0 ts=6b362eca cx=c_pps
 a=kL55mFjriFqHcOBXBnqb6g==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=sozttTNsAAAA:8 a=euRe1gI0GHb8yUq-fQgA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0MSBTYWx0ZWRfX21XlLUY2ZOCO
 oWH7QoDSs0lwCOhUhU13TKuoLKCBZ2MhwQCWmbw1STNEnqFVv5YGX6GBhRuv1M51mfRMA/du8Dn
 8IQgGxTFfV3dZCO39YP73RmYnXmQEvkbxvxDedITDEyrUJkjbURr/Js0Oup4VdYbfeMU7bqMwX1
 q1hjzxM9bg4cgzhqIlODOUD4v6fSpzwIMXCetwUG5+w36GQRiijibQm+VHaoLglvm4o6a1mQmx3
 I8WeSvUtlIokpU4IkS4PhqsupLfJhyqXNSo057H9QyZxP42Tj4aKHYR/6xzKcBna3Eh8EmdoIpd
 AaAMWJ5r+3YPaCuJSRl+YWkAMTi4m2OwWOpkXc7GECDcqJf6ec06v+Dy+thNPaow5/JL064h5bO
 FkmMTFLOnUlHcGHC5S1+ot49+4uHviLO6kVjSBlkes5eVlJnYr57Us34QrDrQBztCQwx8mkkAoD
 B4Y5maZa1GIt2HeNk4Q==
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12011
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 clxscore=1011 priorityscore=1501
 suspectscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310041
X-Mailman-Approved-At: Thu, 31 Dec 2026 13:49:48 +0000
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

Add a Kconfig option that switches the AM642 EVM U-Boot device tree
usb0 node to dr_mode = "host", so a USB mass storage device (e.g. a
pen drive) can be read from U-Boot. The option selects the required
USB host, storage and FAT support. Default builds keep
dr_mode = "peripheral".

Add am64x_evm_a53_usbmsc_defconfig, which includes the base AM64x EVM
A53 defconfig and enables the option.

Signed-off-by: MD Danish Anwar <danishanwar@ti.com>
---
 arch/arm/dts/k3-am642-evm-u-boot.dtsi  |  6 +++++-
 arch/arm/mach-k3/am64x/Kconfig         | 15 +++++++++++++++
 configs/am64x_evm_a53_usbmsc_defconfig |  3 +++
 3 files changed, 23 insertions(+), 1 deletion(-)
 create mode 100644 configs/am64x_evm_a53_usbmsc_defconfig

diff --git a/arch/arm/dts/k3-am642-evm-u-boot.dtsi b/arch/arm/dts/k3-am642-evm-u-boot.dtsi
index 6469f43fca8..7e9e1c746c8 100644
--- a/arch/arm/dts/k3-am642-evm-u-boot.dtsi
+++ b/arch/arm/dts/k3-am642-evm-u-boot.dtsi
@@ -16,7 +16,11 @@
 };
 
 &usb0 {
-	dr_mode="peripheral";
+#if defined(CONFIG_AM642_EVM_USB_MSC)
+	dr_mode = "host";
+#else
+	dr_mode = "peripheral";
+#endif
 };
 
 &sdhci0 {
diff --git a/arch/arm/mach-k3/am64x/Kconfig b/arch/arm/mach-k3/am64x/Kconfig
index f16d26ac4d0..70dafcb7021 100644
--- a/arch/arm/mach-k3/am64x/Kconfig
+++ b/arch/arm/mach-k3/am64x/Kconfig
@@ -56,4 +56,19 @@ endchoice
 source "board/phytec/phycore_am64x/Kconfig"
 source "board/ti/am64x/Kconfig"
 
+config AM642_EVM_USB_MSC
+	bool "Use USB0 as host for mass storage in U-Boot"
+	depends on TARGET_AM642_A53_EVM
+	select USB
+	select USB_HOST
+	select CMD_USB
+	select USB_STORAGE
+	select CMD_FAT
+	select FS_FAT
+	help
+	  Switch the AM642 EVM USB0 controller to host mode in U-Boot so
+	  that a USB mass storage device (e.g. a pen drive) can be read,
+	  for example to load boot images from it. The default DT keeps
+	  USB0 in peripheral mode.
+
 endif
diff --git a/configs/am64x_evm_a53_usbmsc_defconfig b/configs/am64x_evm_a53_usbmsc_defconfig
new file mode 100644
index 00000000000..d1439a2a2f9
--- /dev/null
+++ b/configs/am64x_evm_a53_usbmsc_defconfig
@@ -0,0 +1,3 @@
+#include <configs/am64x_evm_a53_defconfig>
+
+CONFIG_AM642_EVM_USB_MSC=y
-- 
2.34.1

