Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DEBF606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 11:46:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=u31Vi63n;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=RkcFGZj/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 18B0560F92;
	Fri, 18 Dec 2026 11:46:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FyR5SeJEtNJz; Fri, 18 Dec 2026 11:46:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5FFF960A6F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797594375;
	b=prkai6dqwVjjD9fw4gi+LNOvQLX+Gtm57KTvX2BSRESlcyt3kseYS/GGaJ0Ojt6g7v8T
	 HNJoLN7A4SNtZKQA5acgoW9nDSWYiYJE2sjfh3GcHUPBtxdTndcpzLLcwENzmy+CGsWFY
	 Xj4UiqDVC8bxe9WOLP6AkPdCgTCg2RSI4RmKn7O3bzJOs9GKE/REbCXpLgxCDu+wL8m7m
	 gY/B6c60Va2zd8Mj5yxMAx5r5H+MI/wNfWaMMQxSHf0oosIn/tDz9pWWfpf8JCElyvShc
	 t1KdkhVp1PrINyakH1co98ZjTQyDeivNaGCvJn015TF7/Z3F6ekUkXK7IWTrgJ/5y1Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797594375;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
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
	bh=gV6C0mlodTXedcz8holLhp7pSw7HWtIZkfd+8h6QRiw=;
	b=WMBdFkUI+n93AOsoJvjSwYXfARn6fy3hYE3QrNpXchq+3chO1QNpMKceqQo3oGLAWUij
	 cCV7IlDlf4d8LasNAputC+IAVtMDVoPW0JLmd8L1WA/d7FKdTce2h5JRpIoNy2VpZKNYD
	 UpR/o1t4CSfsHtn1PmW+62rRDUDolXiB48At1xxbi4+5nFixEeNQBv6vhUA+Bd5L5Uj69
	 vtEK3ZGiNZ+/vS/1ocrpYjNxoovYrr0VGNX3LWknCUe1uV9mywblqM4D34gT46Td8MIQ9
	 VAe6b5G2g+7HN4AKjKwRN80TXJsGpLjeuNhNfN+k8OwWbxdDhyhqR4XeI8XiC65VyHw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797594375;
	bh=gV6C0mlodTXedcz8holLhp7pSw7HWtIZkfd+8h6QRiw=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=u31Vi63ncbAmkVWcRmg6+D4ExW7qSWo5bRrl4rmpnkqLgFTXtXVc2kAZCv/B42kgg
	 sc00F87FU3oJeV0O2qc1PakZ03EvE2mYk5G/1GBUw/bmVENtOPL7Gplc21p+hhdkFM
	 egkaxVOCtM6AOKq6sl2IkuQaOjAWNshGvp7V25lZK0loZu8SGzjsz+xXVxVf4Op9dn
	 Vx9dzoDzd1qNm1bAsdoc4zDmVF/tFqEMAPuQarR7/CbmIHtN6ufys08+FwONHM7+/J
	 PSDx5o3mokgzT4BVjSWlwAwucwmJc7xrYyAk7x77fTKYBUWHdrzZ2h2yJzytRj8FhU
	 s29i8sWisWyHQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5FFF960A6F;
	Fri, 18 Dec 2026 11:46:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B1012475
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:46:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A1F10822E9
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:46:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hh4YwyyWqrcy for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 11:46:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6843D822BB
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c202::7"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c202::7;
 helo=gvxpr05cu001.outbound.protection.outlook.com;
 envelope-from=ye.li@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=RkcFGZj/
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c202::7])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6843D822BB
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:46:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gV6C0mlodTXedcz8holLhp7pSw7HWtIZkfd+8h6QRiw=;
 b=RkcFGZj/IK4sLrkaQdlDRP3cdaIUrS/Ep19niRxCmqdbUvK4/R7xSSikCZozNrAp5W4BnlSaZ+8v1uwuwvPKctdjXBbDwHjf5t1PogA8JEDw2h0f1sxSsX9DbcMelG6+xKYZmsq7G9gZPU4AoIQj+vrrWa2gwbiu4GcckV+/QMD5Kcpx6uQHE0DeKGmMo5zWsUHXlvzJ022glcHQD48EdWHttv/+k2ttjMK6B8rKUFHvZRLiM0SajHBiQ6uzLhc0EUNcjt8GkcZQGCdwNs/oWx9wRg3pFuGxIxooxzYjVfsk08cmCLhU0OjA1HrE0PGvyhzVaUyqEkdMD9uXMI4Sww==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com (2603:10a6:208:c1::16)
 by MI3PR04MB12636.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 18 Dec 2026 11:46:07 +0000
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592]) by AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 11:46:05 +0000
From: ye.li@oss.nxp.com
To: festevam@gmail.com,
	u-boot@lists.u-boot-project.org,
	peng.fan@nxp.com
Cc: uboot-imx@nxp.com,
	alice.guo@nxp.com,
	ye.li@nxp.com
Subject: [PATCH 1/7] spi: nxp_xspi: Fix xspi_clk_root to 2 * device target rate
Date: Fri, 18 Dec 2026 19:51:01 +0800
Message-Id: <20261218115107.3519034-1-ye.li@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SGAP274CA0010.SGPP274.PROD.OUTLOOK.COM (2603:1096:4:b6::22)
 To AM0PR04MB5121.eurprd04.prod.outlook.com
 (2603:10a6:208:c1::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR04MB5121:EE_|MI3PR04MB12636:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8a3c9426-b2cf-4054-9030-7b2028e5d309
request-id: 36688944-ba57-4dec-13e0-08df5cfc7fb1
X-MS-Office365-Filtering-Correlation-Id: 36688944-ba57-4dec-13e0-08df5cfc7fb1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|19092799006|376014|56012099006|11063799006|3023799007|18002099003|261102123227099003|261009223027099003|261026121527099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: pTdvxO0gS/E0Cb10zCOmLTplVJavNbzCH6GOh/KOckmidK+cbdXUagVb5BrVdg7zwK7BfNLrN3u282XzUeaHpCUOAGF7FcqpBbAYTP8AxkK6RfeAKvVo/xHE69dVs9kktMM5xJ1HGKBVLCeZhO3hT+udyol6jKSeDv0OXvuVPy5/lX5Xb3/Q8reQTEQiz0AKMMlzsCqQFkpx9YmeQl7Z7P07fXxMbwzm+DkuhYNrJNi4LQnUqOVdsKftEyZJ5+mfajfF/3kcgh3zilAqJn8dYLHGtX7JJUVtQZ3pcUVldBz6bh58rmM2t7P85sCks2Y7R4NXP7WS9esncXWpltvO8dvrb26NmDBVR32ugRUqNgSxCZuFEm/0QQbhrFElQxNlvr9yR7Y8yjYWec39E4vCkkT4H1K3XyQKfQuX7zsX/76EcxAoEoqAG4XNttg26Az/1UxoLMuIyBFn5OOvTDTV4U7YokQvvHVwDHj1SDxTATGz7KU5i/CrFty0I9qNSjUqc6KwEqrtT5Bd4qqe53XfaXUUW9tg19wdD89FipOrEVMETSJ4LXXBLOs9eE4hKpTEBYnz18T6KgOAla0dZh842D2V/gWGNDu+EK9y5PYD9hEKIcG7Pvpv557dymRRG3tprTjvOuyTblqBdWB9JixRVMDp9ero51U4UaWuJi+BMSI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(19092799006)(376014)(56012099006)(11063799006)(3023799007)(18002099003)(261102123227099003)(261009223027099003)(261026121527099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?s4i4uH+u0C31XvzZfmL6tETKb6RaaDCRRHkBV7TU6UDyB6l9lsBZyrdbestE?=
 =?us-ascii?Q?SSqryIgKghWpCMmCDhuYcb0uY/JyYJrlMtmYSy2OJOj2RSs9WZvDwXBbiqKr?=
 =?us-ascii?Q?IsOEcSb16CsRSzIH759dKmy+UREezuUbjUgYedEjGadrS6k0JyOTI2btezm7?=
 =?us-ascii?Q?F68VZe/CN3gDqgFlvy8SqqLLlgHpf8KOPqKsQug9SgdKjJPV0z6iCjq0E8Fp?=
 =?us-ascii?Q?oDOyLdkqOiCtnxgt0WdT0/AqxbZzxZYVmTp/8Ps2xP3xQiitp1vKwQhzVEn1?=
 =?us-ascii?Q?GZJTXouxWYDUcSb9wozDxklZr6Jkq5ZAxv0IZdpRr9i2MiER+NEi26WSNWqC?=
 =?us-ascii?Q?Oc9qPhAw5QnGrhy4Q5jcTUVDjIhjU105o6Pjp6d/umrZMllquotFyItiCQGi?=
 =?us-ascii?Q?rA7CosAS+O3t3nz261mk2fa403vbOiSnZwAq/OF9VGNASx3sdTbiGZaQzvzJ?=
 =?us-ascii?Q?cGeQz1xgWDfDySB9PHfF6kkpp9UXPbr5ohjTS5rwN54DfCeEvYdpu7iBUe+S?=
 =?us-ascii?Q?ZEuOozp84LX7ghFNPCNg9ynkov7dASKbHZTNEmr6x9kYirk8TvfA6kTlbi2R?=
 =?us-ascii?Q?dSOGC8q0VoUNU/8qctU5rkEoIhVz/C9BMKcOWdwTPCQCfNpi5E6HC/Wqf3+S?=
 =?us-ascii?Q?5vt5yVM4hcG0Zwsu7RsFyZvdiRiJO+oeaFTNnX0sTDUAf6Q+EGMgR47sap18?=
 =?us-ascii?Q?n3tORhMK1KvGaGoFKWkEZbvDOZ26nWPmVdPbYzNR84riPc7hG51wbt/o5y5h?=
 =?us-ascii?Q?nF+e1R0AWaQ2RQ6cLYoOvbLS1WmEuntWUuiUsQvcMAJ5i/EWIzowtJ28N/fA?=
 =?us-ascii?Q?VjUivKMpuhmuCEDKGNUv/h6+mDegDyGK1vFn14fk0rQ7tEDBBd9aBR4iyuwi?=
 =?us-ascii?Q?Y0Z8D9aTWQ4n4z4Z0FcNskaGJQT7H82HU5jFCrDZFH5w5sX5ZbpKomkUOmtr?=
 =?us-ascii?Q?n16FvRY/fctPVn+gp4HZpqulVI2to1Sod1xVH8T5Z75cNZzvpM66zA1CHu7R?=
 =?us-ascii?Q?H/eHxa5pv9nC88Q8cZrhCCczSrGCHTLpPV74RtsWp8Ga4OvS3VMwd+ExTEKe?=
 =?us-ascii?Q?Db9uSmvlXGvEGFB7d5rukfllVmMXpf1SmaSyuvpyfj72jeQcfgHIK1Lc8SX7?=
 =?us-ascii?Q?/mveoUSa8gIHcZyO6x6gRkVI+E5jMpc1UNToXVj19o3dfDOCJpVY2UJIBmT6?=
 =?us-ascii?Q?dXOnQFLFu9eWOOFWNbOllLB/HRkyyuGRG1sAUIyTH40hrAimh6TU46/3kNM7?=
 =?us-ascii?Q?tSD3w/1czx6k12G11cMpZCRkAIivlW5EWz7/NLcRFFKbcApFquXG39rCcE80?=
 =?us-ascii?Q?yt2ggz4bbMBblABxMu1pTGu4JuFelrcvKzuy3vhyw+wK2YPCWXAFks60DrYF?=
 =?us-ascii?Q?Qtch8BDgISvHOeePuNHVaAI8MF+6VAklKPO8iZP7oWEbPut5CwxcDDj70W+E?=
 =?us-ascii?Q?Y3LQIuCb89tb43067aFhIpeJDtD5DaVd+ljgh4gu4rIBILmZ7QC4m7N33ITc?=
 =?us-ascii?Q?iHXwlfnR4+IwAWn8gFBOshOTAEkGchGosoQmWiNx0AIeF3PjkjjMnKYf/8Ka?=
 =?us-ascii?Q?8ppoBzshZV0AqOM6+5Pz92mVUzULcQ1lBsWrkxKn5P95RMu5T0808k4qd2xj?=
 =?us-ascii?Q?RfTYS5W1QU5mxh9VL5N0GitsEME5kjIr1OJAJ9obLIPHhM/yYjAdEVklz+Fn?=
 =?us-ascii?Q?VflRXZpVjn158YK61UB0yUdDnGOybJPWcWNe1zU6a0Bogot406XnEt+dQNqL?=
 =?us-ascii?Q?2MMXsOwj3K7A/91qHwlQLQqFK3kP3EY=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 36688944-ba57-4dec-13e0-08df5cfc7fb1
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB5121.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:46:05.6787 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BnTYHhy6Y07ap0WF+yGQ1RNGRMe82IE9avh2nlmC0JHokfM8ilhGQ/VGEWEBCPh+ZWlbDwDk1FwQRIo5Qt6+J8eJmSoHjWX3LqnBEG/xU5s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI3PR04MB12636
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	T_SPF_PERMERROR,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Li <ye.li@nxp.com>

There are two dividers between xspi_clk_root(from SoC CCM) and xspi_sfif.
xspi_clk_root ---->divider1 ----> ipg_clk_2xsfif
                      |
                      |
                      |---> divider2 ---> ipg_clk_sfif
divider1 is controlled by SOCCR[10:8], SOCCR default value is 0.
divider2 fix to divide 2.
when SOCCR = 0:
     ipg_clk_2xsfif = xspi_clk_root
     ipg_clk_sfif = ipg_clk_2xsfif / 2 = xspi_clk_root / 2
ipg_clk_2xsfif is used for DTR mode.
xspi_sck(output to device) is defined based on xspi_sfif clock.

if the device works under target rate, the xspi_clk_root need to set to
the double rate value.

Signed-off-by: Ye Li <ye.li@nxp.com>
---
 drivers/spi/nxp_xspi.c | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/drivers/spi/nxp_xspi.c b/drivers/spi/nxp_xspi.c
index 7ba3f00e506..77862300d88 100644
--- a/drivers/spi/nxp_xspi.c
+++ b/drivers/spi/nxp_xspi.c
@@ -589,6 +589,7 @@ static void nxp_xspi_select_mem(struct nxp_xspi *xspi, struct spi_slave *slave,
 				const struct spi_mem_op *op)
 {
 	unsigned long rate = slave->max_hz;
+	unsigned long root_clk_rate;
 
 	if (xspi->selected == spi_chip_select(slave->dev) &&
 	    xspi->dtr == op->cmd.dtr)
@@ -596,21 +597,36 @@ static void nxp_xspi_select_mem(struct nxp_xspi *xspi, struct spi_slave *slave,
 
 	if (!op->cmd.dtr) {
 		nxp_xspi_disable_ddr(xspi);
-		rate = min(xspi->support_max_rate, rate);
 		xspi->dtr = false;
 	} else {
 		nxp_xspi_enable_ddr(xspi);
-		rate = min(xspi->support_max_rate, rate);
-		rate *= 2;
 		xspi->dtr = true;
 	}
 
+	rate = min(xspi->support_max_rate, rate);
+
+	/*
+	 * There is two dividers between xspi_clk_root(from SoC CCM) and xspi_sfif.
+	 * xspi_clk_root ---->divider1 ----> ipg_clk_2xsfif
+	 *                      |
+	 *                      |
+	 *                      |---> divider2 ---> ipg_clk_sfif
+	 * divider1 is controlled by SOCCR, SOCCR default value is 0.
+	 * divider2 fix to divide 2.
+	 * when SOCCR = 0:
+	 *		  ipg_clk_2xsfif = xspi_clk_root
+	 *		  ipg_clk_sfif = ipg_clk_2xsfif / 2 = xspi_clk_root / 2
+	 * ipg_clk_2xsfif is used for DTR mode.
+	 * xspi_sck(output to device) is defined based on xspi_sfif clock.
+	 */
+	root_clk_rate = rate * 2;
+
 #if CONFIG_IS_ENABLED(CLK)
 	int ret;
 
 	nxp_xspi_clk_disable_unprep(xspi);
 
-	ret = clk_set_rate(&xspi->clk, rate);
+	ret = clk_set_rate(&xspi->clk, root_clk_rate);
 	if (ret < 0)
 		return;
 
-- 
2.34.1

