Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDFFC606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 12:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=u15qiJvB;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=n6uainfn;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Gm3dr63S
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A515980B9D;
	Tue, 22 Dec 2026 12:48:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BPczlcQhD9L4; Tue, 22 Dec 2026 12:48:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C4EC380C77
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797943729;
	b=lKaz2svSQrppl/KLX7OnqYFS8CJTiVpHNhe9F1Mc7tMNlAZdGj5Lj8LGG+DuLAbyxRL6
	 G/HvSs1E84V7upo/AaD4y/Asy44GaLAhUkqDxKBuVIG9jK01Z+Qr1CLNBSWjeT6WBeK1P
	 IIeju8nWoohhkkdEXD9P90LIjDaxfiTP6v+f+Ir3rCLilEESAdc0Micf6ohbziMojmkGB
	 MDhExbPupwc5gmRNdn1becOCJL8iNbI9TnjBvI1JFmlEZW0Vt2xN26Q0wBzpIjjo4cA2I
	 TpVEhvwCAN0qtDTH1AHb0RgEc9XvOsVwFMWUxTxL3rEkZSiiaQOxwrcpYbu6vgWUeNQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797943729;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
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
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ryWyGB76SlFF1P6YCn1Hm7YJOqgQel5aK6QpCjbdd/0=;
	b=jvU+bFr2/wXdNLW0tutibXUeIHa0SazE7TAKR6W1N9lBA140ILRAX7o7i+2+i0ZGA/+o
	 BdTptkWLtlpz6FnI/FVL09CQf8Mp5aKb4IZXSmoH9ulMlR/60b+/Zk1rO9we04bEUtRgG
	 Ui1X6Pu7aDz1+0izvXcdTmAZt1sSawZH3E78oSDMboEOqBn+AyVgyJr8Yc1AcgRgbJB6E
	 iAtUddjfFdih+aVZjaqaVaHt8YR+DvEHgjh1zKqMOPOcr4WdTgD49sEovkbQWoHgtrWPG
	 VLb7DmVfJwM7YadEY2n0lEs6plT/ZN+mj98ho4KyLFDssWecs6bEci2dXqtNkogN+1g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=n6uainfn;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Gm3dr63S;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797943729;
	bh=ryWyGB76SlFF1P6YCn1Hm7YJOqgQel5aK6QpCjbdd/0=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=u15qiJvB4S8fj/Lk+JG73AyFg/g/yTVAEhCDKvh/LHfnC8Q4IHpP4OMLslqbTl9Lr
	 YTAUm1rwgKhOSY0Unz2pdCdOU7Qoa6VKp0EViPSNGprwn+/x+3o2xXQUKbsRn+e+sm
	 XNA90BiDTyiUj6LDVgjRoFbNWBscdPOnP7ImjgDPtoqhD8x/6As4wZsoMURfWwkTl0
	 2HyQHQnHtsmpPonJjDFe1RpuGKcoet36LGkITAdnBlnu00Cy2ZDiviGEt2YYURyxnu
	 HpZzK8BtouwmeqrXSGKOk37H32doux2Yx6Arss9yjWYt/hKB2VY8Gyk+gEDa5uhNFD
	 ubvyVE7ma52gg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C4EC380C77;
	Tue, 22 Dec 2026 12:48:49 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B84C535E
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 12:48:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9DA0780C88
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 12:48:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tojyx9G74lE8 for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 12:48:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9F03080B9D
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.154.28
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.154.28;
 helo=mx0b-0002e601.pphosted.com; envelope-from=a-garg7@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256
 header.s=proofpoint-05-2026 header.b=n6uainfn; 
 dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=Gm3dr63S
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com
 [148.163.154.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9F03080B9D
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 12:48:45 +0000 (UTC)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
 by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BMCaonk3209866; Tue, 22 Dec 2026 06:48:44 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=proofpoint-05-2026; bh=ryWyGB76SlFF1
 P6YCn1Hm7YJOqgQel5aK6QpCjbdd/0=; b=n6uainfnu1B4ZnWCRadwtNdyCVlx1
 ndHTtikxE+9w+udRqoWEQjKagassP41jwB2kdc0SPlSTvt9OCoQRDT9JQqzVT4AF
 G+cLHR0bSWRmjtxNK9hUkrT8O4BuB7/GWFKr7a9QFzq/20ZDyn8NPSBcbhWXwI8+
 ww9vzA0PIAoN60698NN1aMMTUsAldt1RiADSWthsFi1rjwAYLcMbmIAzC4KaIhS1
 meBgTi0GM1StFmJHd46FnfpMvhQQxXBKvDiLfkCaAjfZLgk2/8lSspUEtaTdlJyT
 Bj1y2O6nKc7MG5f1RbQ7VY6kynXJrSydeHxMIHPD/M8Xf5caxf27hDnBg==
Received: from bn8pr05cu002.outbound.protection.outlook.com
 (mail-eastus2azon11011041.outbound.protection.outlook.com [52.101.57.41])
 by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jqpmj0rg5-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 06:48:44 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ryWyGB76SlFF1P6YCn1Hm7YJOqgQel5aK6QpCjbdd/0=;
 b=Gm3dr63ST4yMOcfcFd6kpVEY3Qvk5QXPwXfOc4QmbT/aJlsWyFjCVBQyZ7xg/OXGraVsZg6WHIJiK1Hvq9fE/Vps+8FXlz3hYKnZO6iAwsrXWDescpZHK/YzEWyD4KnF0ZfbeLWk5A36aTnk1S2x30E7Mp7e7G/TYm7EHy8MDtI=
Received: from BN9PR03CA0628.namprd03.prod.outlook.com (2603:10b6:408:106::33)
 by DS3PR10MB997725.namprd10.prod.outlook.com (2603:10b6:8:347::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 12:48:41 +0000
Received: from BL2PEPF000352D5.namprd02.prod.outlook.com
 (2603:10b6:408:106:cafe::83) by BN9PR03CA0628.outlook.office365.com
 (2603:10b6:408:106::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 12:48:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 BL2PEPF000352D5.mail.protection.outlook.com (10.167.254.4) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 12:48:39 +0000
Received: from DFLE201.ent.ti.com (10.64.6.59) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 06:47:59 -0600
Received: from DFLE215.ent.ti.com (10.64.6.73) by DFLE201.ent.ti.com
 (10.64.6.59) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 06:47:59 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE215.ent.ti.com
 (10.64.6.73) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 22 Dec 2026 06:47:59 -0600
Received: from a0507033-hp.dhcp.ti.com (a0507033-hp.dhcp.ti.com [10.24.68.129])
 by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BMClu0T3099977;
 Tue, 22 Dec 2026 06:47:57 -0600
From: Aksh Garg <a-garg7@ti.com>
To: <trini@konsulko.com>, <m-chawdhry@ti.com>, <neil.armstrong@linaro.org>
CC: <u-boot@lists.u-boot-project.org>, <danishanwar@ti.com>,
 <s-vadapalli@ti.com>, <a-garg7@ti.com>
Subject: [PATCH 0/2] Add PCIe Endpoint support for TI AM68 SoC
Date: Tue, 22 Dec 2026 18:17:53 +0530
Message-ID: <20261222124755.2395174-1-a-garg7@ti.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352D5:EE_|DS3PR10MB997725:EE_
X-MS-Office365-Filtering-Correlation-Id: b540fc65-1ec6-4322-9b27-08df6029e704
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|1800799024|23010399003|36860700016|18002099003|10067099003|261021121427099003|261009223027099003|261102123227099003|56012099006|13003099007;
X-Microsoft-Antispam-Message-Info: prkBArfK8hmodF8O9e48f1L6am2bdA1jknqhuSihTEQksHJcrJrq22SokIgZ1O3kXcngXRlS6Zvg3/7ZopHZ/R2NVtCNd18zh45xGDlADWeu+Hr5/la+YV0iaL+HKukrZAWZnYiTIw5ZvdU/Fh0dFQ+z5ylMjKWlYMshzgeCAAbO045VaSgksQSKp9NfsBFIgHp7J4c0Ggw5yGg4vEipgweZWbD/FRCdcJw9ljv15rpnW4htm/FsFpOAlL17uWmk27kVabnTiD37xToZaUeojF1V175LLGL4Y4KPHfXwHQ7eVW/o8yE/BYcCqnPBTGNhaFSCI9EYRgWfF9crwdwXmuVHrsW2FL6Mp5GqGRPM/w9ij3AhnEQj+s4WCpOrv0G+ZqxhiF9fR6DXiDJqdlkm9N058jbr446Ple+FVa/Ji1mdbUPh1KC/vfBJVi2W5E4/SeGFrtxWJpO+IRRq+76favru4buOcMBPddMfXcz77clMEOqkthCDIon5zsIoFTuuHmoBbIp+N9kRW/Vw+Y/Tqgp50UrKJHkA1cd69ImWbEaBx22ZbsY89dEQ2w/M85bMT9eK5jKKs+pU7YzxS7G2fd+jZu9EqQw83lCqGVbB+bJvEQOUpPt3WZMr0eaJ0eKgo1IavRrK46DW7Jzbii9/Mg==
X-Forefront-Antispam-Report: CIP:198.47.21.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet200.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(1800799024)(23010399003)(36860700016)(18002099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(56012099006)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: q4x8xk3xa8uM/AyUgTFQ9iqUTEXi41iON6okGeb+2EJEOIQVX6VwS2pv4kAOHY9v6P1Q+5q6Gzpp1oAg+WSond1olxTG7Vpqerqxy9aTFXSmfsd3xEx+o/er7kErXHtpHoTKyy7NlrL989Edb0al3MmNPbYPUQgOKBwWtT9wnAwrR8ip3SzpYRULjbr706SbLt7i3A0BJBglE0flwQSMkEuhP3zvo4usPZjgB78lpQFhmhVAbj+YCACGGmQTvBogdaWLMUthaqQ3SX9zrutxsZnCu1IzYb9McSaceZnXpf2OYg72tn3w/Sc9crB0W/kG10UiA4X/x6jGSqp3aJn9pDKbWQmXtvOj4VdbO9M90K6qliTKGDyO8xOYjYKjOp2qDofNKHapJvzOev4WMvHRRIuoFZfD7IAWOYdZjDotGzdZYJemCFPojTAnXGXuFPoL
X-Exchange-RoutingPolicyChecked: biXwkVmmRlK/yqjI2/DN3S/Rzn+djAt/0cxLDBGGEzBPMnqqkpHCdPRJZ7NHfwAUGosPS/c/98GTuLT7z8wfc8CZUPryLCLQfN759ahPVGuTNL0QYA8KljqsQZ4dsZk8LzofSZqcgQbXBZK73wJEzUaWYAuMOk12IiPYaNx2HWvr01ir+ZRAZctWcYDOuUsglNMFp5nhO0rQCupclBTf4KRUjlyXI+aa1C4LgO+kjIVDCTQN/HhukDdylstHvWCN9dVpWVUO3svbxiQHbbK6+jw7cxA8wfz1Ezlt6Ge1qEvnGSCxPDVdqvKhBza4rLw0S2kqCGqVCamAeK8FcQ4MPw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 12:48:39.4524 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b540fc65-1ec6-4322-9b27-08df6029e704
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.194];
 Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BL2PEPF000352D5.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR10MB997725
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNCBTYWx0ZWRfX6xeMELj+NjWs
 9+VmJBEV/GadgRfMT0RmD9h0QxNgcMIVhX/yvicUh/TLM6dTIMvMCA2DTUF7O4834VXE7l3+tkr
 CG0/HTyZL8gJoGYnSQAQk+k5Vhzhg3f7jO+pSQv0rvnFY5Wc93qjldmgcPI4PoKmaC+wXpB808d
 2JgSq/aqQs09A2K3ZOTq+X+d5xd8/spyFojABYZSb9Bq8DIGLFYejMawnATu9v60KNqHBlEXPUF
 GeSqxG+xOCeprjD2T6Vo5CveNivj6EtCDXRPANJ6/8R7/4YOcWmgM50Zx0AB9sq/4nNygFI8MlO
 kjRKvkojT9U8asqlQ4VM801rxxNdlCBx7kK0dNsiJH2t9E1ePvO6aDVjUvM4KlPK19YSbCaUcqP
 6upnRX90kDRIeJVcKlqtasjetgi1sfjqw/ZdBX76x6shWZevK4l8c2oIPeG14TPzTLz3FwYfD3Z
 BfAMpHID6j2nBAf1Umw==
X-Proofpoint-ORIG-GUID: gd-7tycxnnKTeDp9NUL4ryGr8Y2p5pHE
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b2a71ac cx=c_pps
 a=QmrQXVULtgJTkzLS4HxzTg==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8 a=RXY-lDE17wvfLF5ttUIA:9
X-Proofpoint-GUID: gd-7tycxnnKTeDp9NUL4ryGr8Y2p5pHE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNCBTYWx0ZWRfX+8oJuLQwpZCG
 umR/139GvxMdbUVU7skBIsX/FeKbcrk3bCmxaUDlSd80KMtdQuaBfVsq3+5aRLYQu55N803kiwJ
 x/dOMkRO1hq4wmJfKu910cVLx9ZInc4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 spamscore=0 clxscore=1015
 phishscore=0 suspectscore=0 malwarescore=0 impostorscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220034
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TI's AM68 SoC has a single instance of Cadence PCIe Controller. This
series enables support for PCIe in Endpoint mode of operation in AM68 SoC.

Test logs: https://gist.github.com/AkshGarg-19/cff9f87dd48229521af5f286967299f8

This series has been tested with DFU over PCI series [1], which is
independent to this patch series.

[1]: https://lore.kernel.org/all/20261222121651.2364425-1-a-garg7@ti.com/

Aksh Garg (2):
  pci_endpoint: pci_cdns_ti_ep: Enable PCIe Endpoint mode in AM68 SoC
  configs: am68_sk_a72_defconfig: Enable configs for PCIe Endpoint mode

 configs/am68_sk_a72_defconfig          | 2 ++
 drivers/pci_endpoint/pcie_cdns_ti_ep.c | 8 ++++++++
 2 files changed, 10 insertions(+)

-- 
2.34.1

