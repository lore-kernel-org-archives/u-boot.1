Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B9D4606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 11:46:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=IQsQ4WAk;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=uSXaUBcU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5669661005;
	Fri, 18 Dec 2026 11:46:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zd0hijkFjqjw; Fri, 18 Dec 2026 11:46:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9AE6660FBD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797594399;
	b=kiT0onXN9Jpcx1nt0sFtrCl1tM+uRFbPbOiGk0DcRu1vFv/i1dzCM0K9YJvDqptyEGVj
	 7GEZHgsOOniKLhF6c1sNWXbTV5pk63pV/pfqffYvPWHemVnIpOBg6mEeS1TZS6ZlVhHNy
	 /pCqRjh3z17atk2Bw2IOz7z3OXOxl1eg17Y7WczttiZmUrMxC5xwkv9fTkWyTGVl+GkrY
	 hriFp05rzDRg+mL0doKFKAvy9e++m+oPr2jJ+fxiXj3U4ujT7loYMa9UzVdlEeZXWyofh
	 vc4N2ddQzbMofI+TqlHirjeCHGm+atHYNkP7tGlnHGBMa+MAfJb/4bUKhztUmmbxmBQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797594399;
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
	bh=b0K9pweIx/Y+owlV8UIg/visBq1ekrs5gxwd90VHT0k=;
	b=A1s58svSwO58ZyVFX6+5P2Mw5R9XLXJ/+ax/K5Limz+jDIQ5LaiTWiM2I7W8ClaYH+fJ
	 Iau7OAueu+uMAS2Km/ukM7pX8InRaaFIUuW4aVKAXobawaMaAbpYH43VN3njdt3r+dfet
	 AyctoHquOVPl00XDpl0G5tyXeON6fowX8gILTtTKOzxx1pf9negLH3lrWpRR64m2ywDzM
	 5DkG2LkpUkvP0DHVCID14z6AKIOLi3O6ny+2V4GkBI6lfabNn/UPS+s6QZo+fqw9KCYAp
	 yXZJSnMlu/txGLXfSQjpU5ZZ12J8yLUhGpsm6UZH6XfI4AWQ8Y4W5wL2bpVVVXQbkqw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=fail header.from=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=uSXaUBcU;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797594399;
	bh=b0K9pweIx/Y+owlV8UIg/visBq1ekrs5gxwd90VHT0k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IQsQ4WAkW4JVfwajxvLGaWp/SIL9l8rGdPzQ5TBP/MV8jwp/fC5uMi8SlOt/K5mll
	 PvB45uD5lJoRSrHotGLfjBusyP46PcJokIK1t1RPsd1/fPGDYNZ2uALIrc5llK6DkA
	 OgXgnJDVLFZAINXyXqWHk67BiXjtWgqPLtQwk7+I3f51aOYsHO/DYbrRjrTkdlfi9s
	 CvGmnwhzGNYAjCbYnf9B4G9pta0OnABn4KzCdrH9hAHJmjyGlvrrZNsxNESWqmFNf+
	 Dyogj+jBbEJUxHaOyxcRNgRN49JmOZ7gA6majhRsmrwk6nV9qNfZBRpU9X2JqCeP1c
	 hwgxetB2BiImQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9AE6660FBD;
	Fri, 18 Dec 2026 11:46:39 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0D277D7
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:46:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id F3BE960FE2
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:46:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xwflsJKEu-ve for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 11:46:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D800C60FBD
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=ye.li@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=uSXaUBcU
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D800C60FBD
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:46:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b0K9pweIx/Y+owlV8UIg/visBq1ekrs5gxwd90VHT0k=;
 b=uSXaUBcU5H+mk7P1vhU75usFWzvMxtyKiqmylgNMHaRSCZvCsP1N0mqeY5IqLQZVYwYnNhcazcJx9moFiOOnyw9YBcfq4c7kQEKfUk6TVVpJbBEzYSQKyg/pivLzddBcShTS8VNvTlWj46PUa7N2/fFGLk/aGejHb0vup8XdUNjIcLfYYq3WFIonqQMc7CrcxaZmVjvBsRZk+rQwRnItiHlaGeJhiP1G+mBiafJMkm/vX/5cPSHWfe/wGlLG2+dtdqz74xKLeCjsJXC7Tzbefz6hgVluvcBS1E8Kl7ecSBS8X2mZIDU0tN4UBJY2zHXrk7SEsiZ3/27pxiPnFq6LFA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com (2603:10a6:208:c1::16)
 by MMZPR04MB880920.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 18 Dec 2026 11:46:30 +0000
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592]) by AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 11:46:30 +0000
From: ye.li@oss.nxp.com
To: festevam@gmail.com,
	u-boot@lists.u-boot-project.org,
	peng.fan@nxp.com
Cc: uboot-imx@nxp.com,
	alice.guo@nxp.com,
	ye.li@nxp.com
Subject: [PATCH 5/7] arm64: dts: imx943: Remove xspi node u-boot override
Date: Fri, 18 Dec 2026 19:51:05 +0800
Message-Id: <20261218115107.3519034-5-ye.li@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218115107.3519034-1-ye.li@oss.nxp.com>
References: <20261218115107.3519034-1-ye.li@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0035.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c7::22)
 To AM0PR04MB5121.eurprd04.prod.outlook.com
 (2603:10a6:208:c1::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR04MB5121:EE_|MMZPR04MB880920:EE_
X-MS-PublicTrafficType: Email
client-request-id: eef0d11a-51a6-423e-b51e-b1e77b9f8f4c
request-id: 4d4bd160-2f5b-49ce-51d7-08df5cfc8eb3
X-MS-Office365-Filtering-Correlation-Id: 4d4bd160-2f5b-49ce-51d7-08df5cfc8eb3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|19092799006|366016|376014|23010399003|56012099006|11063799006|261009223027099003|3023799007|18002099003|22082099003|261028144727099003|261022105027099003|261026140227099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: Tb3k18C5iP8zj7LR4IT0EVEcxcGXzfCA4p5StAlSOnVnY9WKGULzi4a9niIv38MFVVeBpdqI6NbTwNqtM8T36roXFs1kxF+l01V5xQT8UnD+YDhj/y0pX/CGUF1spamhzE3Jso4Nq/6nUneoJ0BpJMqQO2TtOdoV1PdkxoCZxiJN8UYjeCkDpjAdESZw7UuHFY2VaprHDP64xv4ymW+H/T/YKhV+lB1i1sPqoIStMd05Elutf/4ybk+Kb0ou9tmIRYjhkgADdMmownFXFlEzsTxEp7iIp8UopuWGOC2y9w1a7toSLkUXMscKYrQHtYglxWKNE5riHcoclvrFk0BO/xJiVA68dRBC9w8iP0UeGzu3vytRGLqO+9shg3C/Dzw1I/AukStnQPxCiLAuf9+quS1QV0THDPyPDCsxhf8jgE1loIlcjhoZBbwzG7kUZ328B/90t0+vFNo3DCfjmc8A6kMIx0RVPHDRyRVhzewLwQHlizn29+nFgB0bYFvS6fIVScG8xaJrlpbQWjlNMD24+Ntpi1g9bQUORVofnvsusNir9ry8pL+D+NyJdU1/qmVtAb/ilUuVLLM7FJrKwsVlwJZ4bJxwOkH0Yr3sWH71MBrBE68VaEqOjxuAOenmj7/83BKtGZDPzpDIMeE5owMsvHaXslaZ+z6RB5G+O/0lrmo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(19092799006)(366016)(376014)(23010399003)(56012099006)(11063799006)(261009223027099003)(3023799007)(18002099003)(22082099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?aW1LRl1prOrRr5ARVI5jddeJXj4XGeKUlHsMLmODrwepfNHQAF+kbzaPmvlc?=
 =?us-ascii?Q?H1AP74Bmwcc+yBTVXcxvluRwet5/UMC0WCGIW3+EEBVmjWj0qKkGac9qEdpH?=
 =?us-ascii?Q?FLgBPJcty0WBWK1aeiGTpV+rxR5ZfeXc9cFEdr6c9+WAVynyTq1wyZi0dDo0?=
 =?us-ascii?Q?4oFBXQ7jcZBJ/DZUB2+amDePjZbUlFBmHHwVY+nh0VygITCcubSqcNgOGUko?=
 =?us-ascii?Q?OFiJfTrvfSp7cfh/cFxGYJNoQgPI4WJS49oDB56boS3XutXPoAH5oy63o+qi?=
 =?us-ascii?Q?4xc7dwHZH2TQ/DQXSbl0eQ+2JzPqoYQ35TrMQ2h2PcNCJL64MX5Lc/EquPkd?=
 =?us-ascii?Q?vZ8zNfGs+gAsy0cqhJrJCb+LpCfA95ppkNIZdzLR9ohWtmo1jda4HmdtyvrP?=
 =?us-ascii?Q?Gv2rQRkWDSQwm699nURxfFTHa357Vg2YXukXpNZp62ED1dSiQIh1Y4e8qD2R?=
 =?us-ascii?Q?m58DkHgYRzIAo4+VdIfvbnS8/P3eBMNuqFctVsyzYnFUiMV83SvlYjrkDNUM?=
 =?us-ascii?Q?gf0FLenxTOHrjHrt1SOsilfP1nDzDYg0eX/LDc4YwWrdNG8DDCgqFnSXBpqF?=
 =?us-ascii?Q?7X/6ZWcoBA1hRD7R+qMhK23IgjlIOGvA1VnZxlUypr7B6rLchgaOxoJaPRfL?=
 =?us-ascii?Q?rtfRT24DCU+NCQqT/tsC5cUdbNMMwBr/PYP859Qsz0XS2HmcdbwppNhEjM/X?=
 =?us-ascii?Q?EY+VY+HBBE730lGAijexIZnPtbGo3GOhVUNEuB5Hl9aCSeXjyKjRuOr7dvLR?=
 =?us-ascii?Q?EnrAcAxEFHmZgeF+TnLExnK69Ogy6usyowZ/WdUcuuXPaYPP/7axKpztDTGW?=
 =?us-ascii?Q?eGloaHrFNfsuBvpBQSZm0lE7tj04RdUizPxW8YMvAgTNvv4XLoMB+Ipx/avg?=
 =?us-ascii?Q?xR5HxmpHxz3gOjptTmcv6yN+piw1Y2hS7k46bGkQX64/asFL1xXRs8l8Igpo?=
 =?us-ascii?Q?/8X2CZHWZlSxFMewMVXrQepgA1EQzZ/e0fv18crRyw9ghvAMOKgRfiBx768s?=
 =?us-ascii?Q?tw/E7gmR4LDjI9jGzVBWrl/650za2gJmqfkJSbvB5qmM8YYeAyc7bNMga79G?=
 =?us-ascii?Q?M/gypcVkkedvsRPcaHH8sj79GqSXv+Lo8wTzKkej5CqFm8Pq4uUoCEwVbUaR?=
 =?us-ascii?Q?ZpmkQ2aMiOu36r9w1No+ZE1ogiwlR9fbh0tNRAyISLhgRjsVbpsoQKWSnBqk?=
 =?us-ascii?Q?kEfymqbvHXR+VSjDz5sQLwbZP0xqGyygzGRj2cscj8WbIDoaRgwRMVV331sM?=
 =?us-ascii?Q?ushVF42vEeASkeAaL+p3X/eG6fVtEUoh1Y7Gyl61SFehjAsAT9S0XGNAzwig?=
 =?us-ascii?Q?yzuFGC8s93MgAw0zH7ESiT0bpzON+eT316F20/nMRR8MeeclPCQOl09bXMYH?=
 =?us-ascii?Q?TvG1QPpZRLjnHE3a9Oo8EPEbq3MnESH4lBtWXyKbniKPokN4QG1ndGjUq4nF?=
 =?us-ascii?Q?H4ZfoZsTW4yUMKHPUnMqc5TaJ9JEtZk9tlcfGK4ehuaAkwu9PjAPMV52gmQG?=
 =?us-ascii?Q?rFdUMUe2AkQY1Gk6FQcne/XmZ9QU3xduPdYYoyExTGWM/r3r56UeXQDy+sZy?=
 =?us-ascii?Q?Pn5pKmnRYS2cvHW4YW4C+QSBcuglYbr9ap3hX7S8qHD+jSZkJlrhZtszBDWh?=
 =?us-ascii?Q?t440HWYpJRdRt22IxNER1bRVVXoho7EVtrDWPS30QcSaKrcnqa+oR6wa5Mhz?=
 =?us-ascii?Q?R2ic1vypzxJC9LzA06i+m6CbY4ZBc9FZTZuJzngIxKb17ZYvK1u0B1xwPpFm?=
 =?us-ascii?Q?aGiIsFF9yg53eToFCDP//EfmhgfEQFU=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4d4bd160-2f5b-49ce-51d7-08df5cfc8eb3
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB5121.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:46:30.6570 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6CjwGGrZ/pb87GNuss8LSInb9XvUA0YpIXiC9gs3N3uFNqgX9fMful/RCORb+3fYC6Fv5g36FEnWt0CScubCPyT9IumPfeYTSAgUkfV/Qx8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZPR04MB880920
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FORGED_SPF_HELO,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	T_SPF_PERMERROR,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Li <ye.li@nxp.com>

Since xspi driver has changed to align with upstream dts node, remove the
xspi node override from -u-boot.dtsi

Signed-off-by: Ye Li <ye.li@nxp.com>
---
 arch/arm/dts/imx943-u-boot.dtsi | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/arch/arm/dts/imx943-u-boot.dtsi b/arch/arm/dts/imx943-u-boot.dtsi
index 8bd63d2e213..463cafd85a8 100644
--- a/arch/arm/dts/imx943-u-boot.dtsi
+++ b/arch/arm/dts/imx943-u-boot.dtsi
@@ -141,22 +141,6 @@
 
 &aips3 {
 	bootph-all;
-
-	xspi1: spi@42b90000 {
-		#address-cells = <1>;
-		#size-cells = <0>;
-		compatible = "nxp,imx94-xspi";
-		reg = <0x42b90000 0x50000>, <0x28000000 0x08000000>;
-		reg-names = "xspi_base", "xspi_mmap";
-		interrupts = <GIC_SPI 390 IRQ_TYPE_LEVEL_HIGH>,       // EENV0
-			     <GIC_SPI 391 IRQ_TYPE_LEVEL_HIGH>,	      // EENV1
-			     <GIC_SPI 392 IRQ_TYPE_LEVEL_HIGH>,       // EENV2
-			     <GIC_SPI 393 IRQ_TYPE_LEVEL_HIGH>,       // EENV3
-			     <GIC_SPI 394 IRQ_TYPE_LEVEL_HIGH>;       // EENV4
-		clocks = <&scmi_clk IMX94_CLK_XSPI1>;
-		clock-names = "xspi";
-		status = "disabled";
-	};
 };
 
 &aips4 {
-- 
2.34.1

