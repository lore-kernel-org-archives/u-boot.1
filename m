Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A4DE606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 11:46:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ThqixDgR;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=cfGP2cvX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E673860FF5;
	Fri, 18 Dec 2026 11:46:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4Z2h4rba8B5O; Fri, 18 Dec 2026 11:46:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 36A9060FBD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797594393;
	b=cNWLYoJuUwJvHn33azBBFyOZJVbk3Agt5/I8B7tWum/gQiNecNvrNIDnm02Zf0aWa5UH
	 0pvaubrBJhIQeQBoSzF8PJG27/PlCMn5NQSHBipl2rIg7JRiHO8GKxs6AGyJj12BOGz76
	 ohpf2bbKl2igSwvWxJAY1lT+IkLlpEG6UfmrVoRDC28h29LJ4gatZI5IuLrwnNuMz7NoL
	 SAB0jWTQR12t5F9Mh0NrtWl9bkTy1An4lB4f2LFQh/8eUi56LteA3jpUJ8UrBtqQXflRK
	 Aikpas52MbA8mfPwODzSG6DiJglWXsIkGDAgyu7ttzZW8hLIbvK1FccuEeTcreEBFDw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797594393;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=UG4HsI/U+/NWQV5uokvEo7wbkymtCLfV2HwgBLWoaqA=;
	b=n5g3lJD/r8gXVEkPFWhr4jld0yta64RIzIQPYhSKd4jTAVQ+6UhQWUiteP89PzV23IPT
	 6L2aZD9b7B8+XB4m7Tlr+u/bAMhKq4kwg/QeXz1lvv1IDBTPa+j1WYRIxMf5qXKixexC8
	 yDbYhLAiN56FldlUp/MAs2J3FxUDvZyNjM+jz3XskREFy1KHHKs7X6JN6EWVpello9iET
	 wQf+iKb0aoHVBuCgKoN/Ohj1CDtJIhMmSfiC5JONurnJho/YPBbPkWti7ehkl/uSCH8St
	 jf8/Jy2JIx9MN2Wmiq/tGqkNgptyo3nS0os/4SgHbc3JbGSYXMEYjHDd7uq3du5BsAw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797594393;
	bh=UG4HsI/U+/NWQV5uokvEo7wbkymtCLfV2HwgBLWoaqA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ThqixDgRW/uH+159Hp0GQ0zdoBWTCv/MI+wGYaGvJazQ1TxfceI0/3PEy9shmud2N
	 jFla5XLk1CNEQqqT96FAnAxtGc1LywiiIf7XTdj0KapdOlWUF82pgEwbG5KTCEKVwZ
	 JXrMMzAFgUAIMPYCSw4kjtDfFvLty9uXvax4yxuLZIjKDUV79R9+KAQ0WZQwYhTKJv
	 CDujOrZrX9otM681ydbcMUa5rQsTx2HPHJyEHv2MsTir8ioWg/4+26Z3LaG1NTYL7+
	 0MUanhLCvOxJx7prOm+NwWVkxeofU8RvbxYSGWeWShTOnRZ3SlBTxOn4P+z+6R5g+G
	 Oh7uTLUVJGgVQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 36A9060FBD;
	Fri, 18 Dec 2026 11:46:33 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 135CBD7
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:46:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 04F0C40662
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:46:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uWBbT0Z4NkxW for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 11:46:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1BADD40128
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=ye.li@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=cfGP2cvX
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1BADD40128
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:46:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UG4HsI/U+/NWQV5uokvEo7wbkymtCLfV2HwgBLWoaqA=;
 b=cfGP2cvXRnce/4ik1nSHQkdNuUC30+CofdRsWuj9wUh6M4wfAMRY+dZsNChlCfsTzuiEI+KJfUiyhrjbfSlPjxLDBHyVJ3zmLtCLU3tapA4teJDVtLPuhTV43tAmEuYpAmuWFf+9q3tumntkNE0dcurJHZE0BxVCVz+ahxkRlVYj2/GemVUn8qX1MsQzCh8Sum4c6eyEvwvQjY5h3J1aVMELg8W08D0RdOsBAiC9/AXF6OnBKvH91nFUYYz71CoQ/CuQTB+n9mT0Dsh49K5Uh1mGA+SULdyu0a3OZsQ4AVFeE9FAD/oW6G4GNTgqUeTD8s+u1cSlvGQfv0I7+pBSEQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com (2603:10a6:208:c1::16)
 by PA4PR04MB8063.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 18 Dec 2026 11:46:24 +0000
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592]) by AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 11:46:24 +0000
From: ye.li@oss.nxp.com
To: festevam@gmail.com,
	u-boot@lists.u-boot-project.org,
	peng.fan@nxp.com
Cc: uboot-imx@nxp.com,
	alice.guo@nxp.com,
	ye.li@nxp.com
Subject: [PATCH 4/7] spi: nxp_xspi: Update register and clock name
Date: Fri, 18 Dec 2026 19:51:04 +0800
Message-Id: <20261218115107.3519034-4-ye.li@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218115107.3519034-1-ye.li@oss.nxp.com>
References: <20261218115107.3519034-1-ye.li@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR04CA0216.apcprd04.prod.outlook.com
 (2603:1096:4:187::18) To AM0PR04MB5121.eurprd04.prod.outlook.com
 (2603:10a6:208:c1::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR04MB5121:EE_|PA4PR04MB8063:EE_
X-MS-PublicTrafficType: Email
client-request-id: 622e1cca-7999-4f78-87ed-18766b08b5cc
request-id: 5d9e04ff-bfae-4844-8ad5-08df5cfc8b23
X-MS-Office365-Filtering-Correlation-Id: 5d9e04ff-bfae-4844-8ad5-08df5cfc8b23
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|19092799006|376014|1800799024|11063799006|56012099006|18002099003|22082099003|261026140227099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: NtuZv5ThNtp+AYlujlDEZKCI6Oogh+N/bIOj+XGfEGpfQbMSEVWiE+nEA5vztYDcBU7PN/zIk+iZUgl3g3OxSW0CMclYmkKiWIja0HOGyH+dBmxBuMQtQX4tCRE2dZLGk1PUIX5LAJa3uhMPo0z/mmoJn7tsLvm+T74abztL2RNQ1UzhcmpcxecpSvQ0UMwc2x0gAnfloNfDB7pv706FAL0iHsjEJveU7J7DQYXQ4W/nUla+Aw//V8y5m4NzaO6PBYNRjl9uaJpyZhEeO+JehpAKah0dqJAaLO2TIG1Zovkjvg7Pdh56BNYKEmR2ulurZSYZEB/0L7Ht1h//9WhwE05eY/ZtUpHZNKu1+j5iIvwnNTD7B3WnJPwzX5x6JD3BWJeO9MZ/ipZgqwU0ixzcuFqcFkcP4xrDwvw0u0if1BoVCmAq+lRYogpE7f1H6G0TmY+aW+DpELH2uB23Dl+GsBCIzCd4zITXCdaT8Wp8SUnDvuaMuKBp9b6WWJXtfWxWZjQAI2YtAxi1q+5+/VHMh+17C8GWAV975QbmNcyAZWfiIl0LVCHtgasriHqfExy33ot3HtBd/e0aU1/oVmkTF7de7mTgbSUt5cf8DJYiShci1afZ2PDdOaB4PkSZSkU9Pf8pyW3g8uwN5vqS2lKXM3O9aWGzXKCjKRQM4Q0ab4w=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(19092799006)(376014)(1800799024)(11063799006)(56012099006)(18002099003)(22082099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?wdUSM4zKyFiWWV11T1Fj1UuDM5lVE+FWT1TOcM2fDMku47lUVlM/juoh6IfN?=
 =?us-ascii?Q?32VMfXFx2xksdfqgCe2qhiC23mDnZTv9gIzNoX+vNE7QkzVKxMKBJ/qXkdk2?=
 =?us-ascii?Q?4jWoT1c5cZ62H3cVfmhTffXIF/xpOa/vR5bBfKaMV25ciuPFDw6m12cfDTaH?=
 =?us-ascii?Q?5yWqVe828uvynznAkM+DXoJEdvv9WhkoU4wEc1ZUPE0sUthwHcEO6P4zJ5Ig?=
 =?us-ascii?Q?s9dskgKnlV8cqOXpcYVKHHos5OL92d6HeilngaAezW2fD8jcnT+J/fF9cW03?=
 =?us-ascii?Q?WgD/OBmkjePc794pzQCIzrsFCNbS/Fx++srnFU20kF9bA90l0VJ8qjXy+Xdx?=
 =?us-ascii?Q?oWnQ7Qc2fC3tigs2l644yPZcZzq0ayR459ByNZESxIK9Afch/4raiVjZOwgF?=
 =?us-ascii?Q?4KZYiaBNvJ2qAURv8P8ByQ+CUMxmzaSzMzKA2CuEh8bi+7TGh+L8n86CjCgu?=
 =?us-ascii?Q?+A1S4vvlsvZJyc3cSKYJV5KCZfN/y+EZWc3+MF8J73nT7eQh5YvFEJxBafAD?=
 =?us-ascii?Q?390ei/sqjCufppLvTUxI139AxQowHTXeYke0rJq4/btIeMrJEAcyoxwLwoAY?=
 =?us-ascii?Q?b82SZhhCvFuUiXkpHafkNJ5EjeJTzeWHqp2ERsPM1wIaB7ulpikbgSMwx0P/?=
 =?us-ascii?Q?cru6Rw1h55uVtqmXRo34TRs8jMlv8w0UWPd5/uFnjn1NTvrkJJX+cRgJ4MHh?=
 =?us-ascii?Q?R1F/oJaCX5LymoEfNE4m1CL+5yL18iw1lH6nJh0jXR4LdqN3lkivu8wPN3FX?=
 =?us-ascii?Q?nY6ZkYu3quoOpVU5NxFsIPj/acykYjoOhcdTYTrdm32B3Vz0vmIXpXrpMH2Q?=
 =?us-ascii?Q?nIPYEWFEULklortNawfIgLKfaR63WMbn/xwAj/OXyZGx8mUxZH8sqQFzCG4q?=
 =?us-ascii?Q?fo9x9KR3jVBk+lc0/NZEoGKq8n6gqCtjk3PyzI6Hjt874ZyJDWCUEc/7+NNk?=
 =?us-ascii?Q?v5vNPFLRVD1b32JUC+OQjUqs3Zp59twrLAFZhB/ukcphCDXuzgpsGiAvkUJc?=
 =?us-ascii?Q?QdgjyvVQLoVpyDZUZcU2JCP+kP0cocNoYR5/Myk5vsDUb4e4Kpbbr1a0ma1G?=
 =?us-ascii?Q?X5c36sZ3y+KgbBAmX9U7DW5ZInsbRag/vBdXRuvfRTyoGQ24k/IuFfg/xS0b?=
 =?us-ascii?Q?AxKohVNm6FNuyEu1/YYN9Ae63wk544lU9om+NynZ1wS9UDGorfBVUVSl+8UY?=
 =?us-ascii?Q?1QX3NjSd2CylfJtdY6KicQNIp/b5YebMjxovAYuESHBe7eBdMmsLvKm725+s?=
 =?us-ascii?Q?JlIc5V+t5MWsgu1EpM8PGZFw30OPiQlhtmpyFVG35bg+10VJrkt7GuPe8hGV?=
 =?us-ascii?Q?TQsZvmPc1gZfl285J2fqr7CwGYh6VMuezj3X/G++Ql+x+l+wAZC/WAqriRAD?=
 =?us-ascii?Q?86JsYLyO0N3UZ1RbuePi+UpQgcJAcWh3DxgvWud8Af+SBFGJxLqdwG9sSSbe?=
 =?us-ascii?Q?aJRg7LobYCVGpAqdUSP1pDOTWj+WAvKgUgnV+irQF/BAakiswD5+u7I7y2LB?=
 =?us-ascii?Q?UVXrYyvj/7G9Fi4iEIRenU5Z4Ak5jbtMSaZkjXrfCX32OPKLlHM1d/qIUBAf?=
 =?us-ascii?Q?ioZH7LSXPUZS1d8P4b9NjxG4jOZo03WqPCsjAzHp40ZIcGzClsixTgYT/q4E?=
 =?us-ascii?Q?BkqwHWduX1AYJhQ2+j+NMQJXipHNAapJ4wTipNjy8X7XIP6Lt/t35TXzfllp?=
 =?us-ascii?Q?JCbGUpvLO+cf7b8xizRpSO64JIaaEnjanUbdamM2Rpml/d+uUt6Vd2GZK3tm?=
 =?us-ascii?Q?hPFBYTv8jLtmaTW38WefXb/nFk0tmCs=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5d9e04ff-bfae-4844-8ad5-08df5cfc8b23
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB5121.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:46:24.6863 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oo92XTiyAF5IxR6hqYHNG6bA128xhMQUEDXVwEacl1ICKrEiKJlaFwhJTDG6+P+UGLOosbiaNtwSGkRq4KsmH55M3oArfL7RJ9aFlwP+kVs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB8063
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Li <ye.li@nxp.com>

To align with upstream dts, update the registers and clock name.

Signed-off-by: Ye Li <ye.li@nxp.com>
---
 drivers/spi/nxp_xspi.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/spi/nxp_xspi.c b/drivers/spi/nxp_xspi.c
index a7d761b00ae..27e52bdb0de 100644
--- a/drivers/spi/nxp_xspi.c
+++ b/drivers/spi/nxp_xspi.c
@@ -741,16 +741,16 @@ static int nxp_xspi_of_to_plat(struct udevice *bus)
 
 	x->dev = bus;
 
-	iobase = dev_read_addr_size_name(bus, "xspi_base", &iobase_size);
+	iobase = dev_read_addr_size_name(bus, "base", &iobase_size);
 	if (iobase == FDT_ADDR_T_NONE) {
-		dev_err(bus, "xspi_base regs missing\n");
+		dev_err(bus, "xspi base regs missing\n");
 		return -ENODEV;
 	}
 	x->iobase = iobase;
 
-	ahb_addr = dev_read_addr_size_name(bus, "xspi_mmap", &ahb_size);
+	ahb_addr = dev_read_addr_size_name(bus, "mmap", &ahb_size);
 	if (ahb_addr == FDT_ADDR_T_NONE) {
-		dev_err(bus, "xspi_mmap regs missing\n");
+		dev_err(bus, "xspi mmap regs missing\n");
 		return -ENODEV;
 	}
 	x->ahb_addr = ahb_addr;
@@ -760,9 +760,9 @@ static int nxp_xspi_of_to_plat(struct udevice *bus)
 	x->config.env = 0;
 
 #if CONFIG_IS_ENABLED(CLK)
-	ret = clk_get_by_name(bus, "xspi", &x->clk);
+	ret = clk_get_by_name(bus, "per", &x->clk);
 	if (ret) {
-		dev_err(bus, "failed to get xspi clock\n");
+		dev_err(bus, "failed to get xspi per clock\n");
 		return ret;
 	}
 #endif
-- 
2.34.1

