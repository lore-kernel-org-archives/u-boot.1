Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9C5A606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 05:38:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SyyNaSI2;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=XT8m/tlo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1E42880D88;
	Tue, 15 Dec 2026 05:38:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tL2vDt8qCo9W; Tue, 15 Dec 2026 05:38:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 692B880D81
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797313124;
	b=Jn/Q2sk4N+jmvfgrcX1fNMOGq0n0toSGMQyM9PeEl4MPdApbbgRxwvEzbC/rUErxogye
	 eJAibKS64FhTuaIvNGXX0zWQ1bQ07icHO7FiUDoyLWHOTr7sVeZTRRPyLG1Az4mYP1cEI
	 4AZZuPiRZhN2OMp24ZEsfyN6oPk84W/mgkfsYexpKo+KxP82D7vQt7J5zY5Ftce5f1x+A
	 y16tdGYBaPi1OKSiu7zfiNh1rXtj0SJhdGnC4MHZwsinQH80Vwpkhs7gsRn9uH7UypH70
	 0voIs08Oo9tOMcZAb34//R0q27XuctG0ubpm9NJJU0onXKAsiPbhMFTBvv+/dDkLgLg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797313124;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=NBoSoaMkH67p2WhbDc72CrTwdLsXBFS8vMhV7iQiSu8=;
	b=O8eQ4Kjn+jFfraa2mbMnjJ0jIH00nfY5o06paZxEmgvivhxTmTJ0IX9uTFV6rJIFcnFo
	 20skI01OCTOnCEgJVKtPRoJ+6zTBH9++vB62y/4P2Fj7ytbFtDSxsyjXc3nD1RVSx7xKg
	 uKuSzMP1IEnknCTlGsMw4o9PgHUQTQcYPF6+NJkzPcIcyklU+PAmNysu724Zt6+0kiZCA
	 ApHa0p7zCZaM/ZkD5zDezXiY61/S3RLL0Eh3SQn+nSz4mqW7WDeeuaEMWsjPMQE0iEBXL
	 h8+P1GxnAxBHjG0HZ10KUt4rxAfwke6yKxeuUeFXDIEFmMsHTRDp7a6GgzGA2QeTBEQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797313124;
	bh=NBoSoaMkH67p2WhbDc72CrTwdLsXBFS8vMhV7iQiSu8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SyyNaSI2L97QbEaJM6giAEkqeh00xwGbiUlVBiIzqt7RwLMmmjnhMmmzfhgAcYtMk
	 5BhNUYL/UWrL6fefKSvoA1I5Gp4zBnS8hJ8Yx7jDHK1eacd2V0xAZ+h9q3aOO0m2w/
	 hfZ7SNy+Vv01rJfFemUCoGXVlX/oIAJKHYwSkA8fMFa+d8MOkpJ9OREFiHJTfPb1FD
	 inxyh50LbPhp9vrQ4T015tgvId+Y1+EPyZCIsOtlIDWqNh5wrLy79eIsSHgocSRO7Y
	 +l0QOF9Qq/nPnHIuMFrAe563rkNylTl1xwgCfH9QO9w5Z9GcO4Az7gYCjZx33TTjcx
	 P3DkWWjYAtvyA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 692B880D81;
	Tue, 15 Dec 2026 05:38:44 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8BD9A1E3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 05:38:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7236F60649
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 05:38:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AFa_yNn7M4Y4 for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 05:38:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A18A060685
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c10d::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c10d::3;
 helo=sn4pr0501cu005.outbound.protection.outlook.com;
 envelope-from=alif.zakuan.yuslaimi@altera.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256
 header.s=selector2 header.b=XT8m/tlo
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c10d::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A18A060685
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 05:38:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NBoSoaMkH67p2WhbDc72CrTwdLsXBFS8vMhV7iQiSu8=;
 b=XT8m/tloAr5V6eQtDrjrDb9oul5dFdMOhniUck3W0BACbQpYYHBUi89HoAvLnqfICriu/5ISxLabT0vyNPJtkVK1ycJZCBAZrAzm/U0K5IE5yYfupRpC5zqtkXRVg5SbzxDYEUGPUTag1PB3gBwPUgYpBwI/oavS5hu6q0iI7tBkUbLKFt2fBIUmrkPkjGSDarkPlXfwqYfK20RNgBUEKIREb9AjTMKxv+dUjBfmK0NSOWjDg7JeL+UaRsD+OK85WrjKCIylhBo8XhsSTWxwpAkYlqYJpRd5onuwA2M/Ql85SsqzEssE23BFpLvo4e+pRYPAh/d5czgCVOs3IrLfOQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from PH7PR03MB7063.namprd03.prod.outlook.com (2603:10b6:510:2a4::6)
 by SAWPR03MB989596.namprd03.prod.outlook.com (2603:10b6:806:55b::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 05:38:37 +0000
Received: from PH7PR03MB7063.namprd03.prod.outlook.com
 ([fe80::f6cf:4203:1cbc:cd21]) by PH7PR03MB7063.namprd03.prod.outlook.com
 ([fe80::f6cf:4203:1cbc:cd21%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 05:38:36 +0000
From: alif.zakuan.yuslaimi@altera.com
To: U-Boot Mailing List <u-boot@lists.u-boot-project.org>
Cc: Dinh Nguyen <dinguyen@kernel.org>,
 Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>, Tom Rini <trini@konsulko.com>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
Subject: [PATCH v2 1/2] MAINTAINERS: stratix10-socdk: add myself as maintainer
Date: Tue, 15 Dec 2026 13:38:23 +0800
Message-Id: <20261215053824.1814645-2-alif.zakuan.yuslaimi@altera.com>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261215053824.1814645-1-alif.zakuan.yuslaimi@altera.com>
References: <20261215053824.1814645-1-alif.zakuan.yuslaimi@altera.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0210.namprd03.prod.outlook.com
 (2603:10b6:a03:2ef::35) To PH7PR03MB7063.namprd03.prod.outlook.com
 (2603:10b6:510:2a4::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR03MB7063:EE_|SAWPR03MB989596:EE_
X-MS-Office365-Filtering-Correlation-Id: 7987ba23-c6e0-4dff-8c0b-08df5a6daa51
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|18002099003|22082099003|55112099003|10067099003|261009223027099003|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261026140227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 3DnBBiQTe7XiuNYDFqNwNxMcfoxqjUXTNXigY0ixHsxuU4jHiyxmvRfnfnA8lrj/tiVVk4exob8J1FUmc1Dvl5T7fhNEcOE7GTUX9TPPIHhQmp0M6YUIEEWS6fTygp24FJ127JXVpAprigWJYU9cCvXCMidzWTe23U939F9UHoTYjByjmViYHWixs1E0H+wrl6ht23pCvh9pS1O73ibhbnL+H9pOoxaKJzKR1x20+0DHSCHbX+N89KZF/a38XKmiqbfQjX6JoPO2fYJItaXoY2COwTXyWLt7E2nyw+ai7Zp60bL+9Fhw2fQOxEfE3ouHsCvLmZ+eI8AZ7zUVkXMMnx//G0hXBWSKLvKz4s9JSGwIO/6cZNxPNQrwx/47LlB6jbprznAO9N2gddw4tVwr4ofGTCjiPaQuXrGb3XtzUPaQSzVvbOBp8AXm3pe/H6T3jrWKo5pl5YZIV+cfB8CkgdurBSfVN5XnRHJPufLE5nsJqnyvNbDy70NEGsjJG3s06VjITrvxfrrdeu6s8h+1kvSmxhi8g46wSGbAK9ZK38Jj8vqJvfGLnVCexN0GtuiQtTr8v64xPnkaHc8dp5ABw7/y+bPA+gLYJJuRra9d9VL98z1hce/Z6IgcdZxsGFaO7eem5GlseatD70nyktPzNYXVUQt5aZCfRIP13B6GMpI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR03MB7063.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(18002099003)(22082099003)(55112099003)(10067099003)(261009223027099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261026140227099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?EoshWPJDe3hFpktW+rPX6ZLyjykt4bobmMxNaoGG1DXaSf9L6kh190oFzFaM?=
 =?us-ascii?Q?jWrU6wQdKKPZvMBEgcVbtoRNksQGRhuu1a4qgHtk6lYSpP+de95E0W3X3nUy?=
 =?us-ascii?Q?7wLakYuuxElFgFtB6+dJqkhH33+5GFMjT+wrbB+Y69cTFsYY7CDBCCreBfly?=
 =?us-ascii?Q?XdKMX5dxxoOXiQlQJc6rJ75KdQ51hy0/ifjytVDWTFYlUCp9BdQGnZrXN9zO?=
 =?us-ascii?Q?79ufAQV5hav4m4/BqeopcMIyAkszZ51bvHHlP5yM7ehxcaIZwNxtp2yFhtTJ?=
 =?us-ascii?Q?Mntwua1mdzSsVcV4jvzJZc2Ykj2W1oSQXZzbiYHN480UJQZg2UCBGt/roYVa?=
 =?us-ascii?Q?xvpVRaB0LL+zEfMhwQngmu6788pAaqye4zYt551zZH2n1aIE9ieWN7Vle1uV?=
 =?us-ascii?Q?8hRV+7OYrn/ZPbm7I8kJPJI2cuzcnGiY9kayMCce/v4UnuZEtm0J7S0bUr7f?=
 =?us-ascii?Q?sw4LTz/HZWyPV7mKyVosbKyY65FdKILHQRgW8GgagtGO8rL9KYYCF1LcKtZO?=
 =?us-ascii?Q?KFs5YONbA3sxfyTMm98rqAGjbIONn5MwZKXOBSsBe/Ekafc0hpUgS4aQG32g?=
 =?us-ascii?Q?sEbt9zVChlnofJe3tSoHRQ0ceQ/NEzkTQIUfqXIdLWHWNiwT5fVFeStLBU8W?=
 =?us-ascii?Q?rU1C86EeN+BFwsaII4u7YLUN3gt2yd8d/6s4LkfAwQjj9cnIPpBPp/pioo9e?=
 =?us-ascii?Q?j0ILt2t/9o4KCa1I/JdSO+HchMjg3mnGlgv2pbH7GiTP3m9cV6yBWanSMrN3?=
 =?us-ascii?Q?d8IHeCUxMKF6/DlQBC30pFrOnstBWsJtlfQQxPlXVT9DQfhLtp9T2jzOIH7y?=
 =?us-ascii?Q?M4yxjDRoTaSoZF87Gd59POSUgCXeRSKDT6pKwEtCnxTWAjfc4jgy9nPUxf67?=
 =?us-ascii?Q?NBU9RjrUx7XAT2cP/mFNZD4+PyBvapNRtXG6LN2b4y3fs4n2yDqQcS7LgYxy?=
 =?us-ascii?Q?Lunsm+MDperRv4MwJZO27NzzCZ79cG8tB651U/NWdJZnAXj7nQdmIKskGsZQ?=
 =?us-ascii?Q?zatW2zuZWnSXZVnLPLbts5lhTjhoShxG5WwS9N0gr7yU2AHke15Ezn3CysMk?=
 =?us-ascii?Q?CySBL8hcDto33tYPgGbP5ZBlOgKyzsGZG9d8SGUeWgd/3ovDDfpGn7njwwgb?=
 =?us-ascii?Q?WjiH6VFuVt6InspjkMvMqq8r1SVImQbrnMmmO2JCKR/cdFupFE+B0QV/OfPr?=
 =?us-ascii?Q?9fMIy/V3Lwce81DStqh3bpSOPxdrZ6y8jrexpKJ9cyv5ztsa9ZKLQtVscVH7?=
 =?us-ascii?Q?4qvw0wOupCns2q9MopK5k7lD3KBOBBdODFSHVsX45JfB0ZG5wMJCt5YJMn/1?=
 =?us-ascii?Q?R1hDQ1nFz2yDb26dF2VYgGl+vJ+STuxe6O7Nh4xb0S9WVzbkvscdoqSuTaJ4?=
 =?us-ascii?Q?W1lB3FMYvBveez4n565v3Qk12f0BwYAi8+ba3CC7Gdz4+UwK5mmD6sSBqILm?=
 =?us-ascii?Q?0xGpcK3fYwKM7Kvgs/M10MZk0Vq2wvjkLtEzyv8XXS9/Ovp2B+JRUJQFDRLL?=
 =?us-ascii?Q?AcVg00tOcgMnse0xeRmEGUR7c9h8AUrJOtHet9NiXJfGPz8QRMOtfLEIb6d/?=
 =?us-ascii?Q?aoqqn+fsN47q/PJQpOZnU1Wl74nbTmvO8xpXq5PlgPW5b/+o0PmMLasfEU/K?=
 =?us-ascii?Q?eXNJoYXyn0i4Bl1GBJv77DJpwbuCTzpgvvuZ/ymGEEhVR97aO05cOEI8mvaD?=
 =?us-ascii?Q?4eU74v8sE46kRBQvVY0vFqPYxDfeNOQpOu7fZwELso8iXfPU6ahKxYevWyek?=
 =?us-ascii?Q?5arIC9cBHnydFTl6djddTmgF5NFokvg=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7987ba23-c6e0-4dff-8c0b-08df5a6daa51
X-MS-Exchange-CrossTenant-AuthSource: PH7PR03MB7063.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 05:38:36.8563 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EHcO2wGL7rGUz5TcugK9bicnbEn1FplxdVHO2f1CtTQH/hPjQP6a8PayHg4lKzoDfaJKdbiBMrjZbZfjw0aBZnuoKvtiz9bwpmMo14niJRo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAWPR03MB989596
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

From: Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>

Add myself as a maintainer for the Stratix 10 SoCDK board.

Signed-off-by: Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
---

Changes in v2:
- Placed my name so that the list is sorted alphabetically
---
 board/altera/stratix10-socdk/MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/board/altera/stratix10-socdk/MAINTAINERS b/board/altera/stratix10-socdk/MAINTAINERS
index 6733eb4f388..bcfdde12978 100644
--- a/board/altera/stratix10-socdk/MAINTAINERS
+++ b/board/altera/stratix10-socdk/MAINTAINERS
@@ -1,4 +1,5 @@
 SOCFPGA BOARD
+M:	Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
 M:	Chin-Liang See <chin.liang.see@intel.com>
 M:	Dinh Nguyen <dinguyen@kernel.org>
 S:	Maintained
-- 
2.47.3

