Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8418606A32D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 11:32:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PPugN9kf
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 923BF81199;
	Thu, 10 Dec 2026 11:32:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5ox10bT2hjtg; Thu, 10 Dec 2026 11:32:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 990D080D35
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796902366;
	b=s/Mr9N9xQnID9Q4i6DC2eQXamc58MDd6N3e8UWa4dSjeYKW4biWvqVm+x8axcTX+2Cgt
	 Kx4nlNoedU6uhstZ1gP90OWBQbJa67avGj+vqri+Nb/2hX2YyoVSNfIyYj8YNAObAnhei
	 lPAX41vyDA080KQcOH5ACYLsxOkA4SYLTe8uqRFJzY4s9OgY+VbV/gs4pINtYnAmO8VjE
	 IHh+rJbUSfRpKFbgHnoh+O7BkRVogcql4wboyCQ9cep4HJUiQn6zY1z4frFdtL3rwRyae
	 HB6/Xm6j+Ysnmivu9zxY9Qq/bl53Wv5XFi7RP7WYJqpnYK3nP2AfP0L3minuaF8tYiw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796902366;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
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
	bh=GYO4Sty2ii7aCkx6uRYmeFNu9bIPr+tU279Iq9r0yz0=;
	b=IrOfLV2BGwOAmB6GJ+cVzkwPoq4AKPIQRci3hRyutGVzqQDJ+k8Fw9+xnhT4RdGVMKrC
	 Scq/WSjCrOBAwB4yITgUwY2RqjnwgwCaz7vci/sc2ffBhzb+2mpOFhcENvlOaC9MvhPuA
	 K3wfA1d9mGUWAMV+Ocd7VRcGQlQgvh+a5X4irFbcG1NLJuLTGO+ytVLjiTbWPXRW/1Ipk
	 Kjvujwq1+stuNfypai4rryt4AAseEET5ojG54fkY7fnMhSfMUIW64bdNYRqHsHe7qbJBq
	 b8irLbhFoaeUomwEyUV3v3lk+pEsqEf5JEPKgmX1UFrh5Mz2QHnnKaCSM2H+3oiBbaQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796902366;
	bh=GYO4Sty2ii7aCkx6uRYmeFNu9bIPr+tU279Iq9r0yz0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PPugN9kfAtp7V+HX0qCQeAxOqW62pKBQdXJKzPsh8uPHL2ohXZVM7CVnXnfC50ak/
	 NuMwNgu9FWMKhL7P7ye28w3w5l64zzluK2gWU5j52R7cjzFQdKddRA9m/Qfi9HLtvw
	 jJJvXJCi6cJmIKzGz573UPYJjPuc4ZXe2WJcLnqIIZ/z/dg09SPFNQCHDhsFFwnXTR
	 1i3H6mdGxzr+tqx5D3RmDLsXEpwDISaw9VY2KVZAejS+DF/55DnMotATx/HvF3tQVF
	 tXc1Z4BcsxZcOAZzMrtLN7UDiV0KGYZ/6HNxmBG22Qs11HHjkBt4FKbJW7luWsSEDy
	 SzlOlN7qsB+9g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 990D080D35;
	Thu, 10 Dec 2026 11:32:46 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 22DFE76E
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:32:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 151A0608BB
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:32:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2WHYUkcV0srf for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 11:32:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 74B876086C
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::70c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::70c;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on2070c.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::70c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 74B876086C
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:32:40 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:f::18) by BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:d::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 11:32:27 +0000
Received: from BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn
 ([fe80::a601:a500:51c7:4491]) by
 BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn ([fe80::a601:a500:51c7:4491%5])
 with mapi id 15.21.0639.012; Thu, 10 Dec 2026 11:32:27 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, vigneshr@ti.com, takahiro.kuwano@infineon.com,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 2/5] mtd: spi-nor: Service the cyclic tasks while polling and
 reading
Date: Thu, 10 Dec 2026 19:32:00 +0800
Message-ID: <20261210113203.2109221-3-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210113203.2109221-1-joshua.yeong@starfivetech.com>
References: <20261210113203.2109221-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SH0PR01CA0008.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:5::20) To BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJSPR01MB0531:EE_|BJSPR01MB0577:EE_
X-MS-Office365-Filtering-Correlation-Id: 823bfaba-c3fc-4fac-4b6b-08df56b144cf
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|52116014|22082099003|18002099003|38350700014|261022105027099003|261022075727099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|10067099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info: cidHCWOYsRL/zNQXZHXnXnol/8mrZnPwLgKeFjI42D/SmRrDGiO/c9qZZXXDj+2fe+dM7Qk3vOXGqDkvm+IVzVxKm1gkfNHXLJCwdbq+yc5xoYkMQrvcg6Y2thmgDuQ6CZUuarkxF7S70weaJJ74t2cDizp1S1nXNtb47p45RriOHdNjNTrFKhvTYXpkl2uDy3ObGkYq+LHqV/57wSzC23+H7G12bSzdUTBW//MFlK3e1nqFVrgWyVAdJsmLAm4J3au9yCxylvvc82K/t6MnCiaYscj58T9j3w9AI12hVSLTamqIp+yO+XH8RF32LKj4q0XPMoigwREbYefbnb/cnQ2aDoDz6AevM6At1nE7VL746MyZ0vCw0IENmFO2nXBmYo9TFVYNUOjwNwI4ITTWu3gib92igow+L6PLK13xwQeRv7PUfhDK5w+VPqpqmRCd9VTqgcRTgBiZdadRQDeOTuaVwiZIC5rgBsIFW4B16KySfVFuzAgBvDXEzi13JDQMrQEUDZNsMGJ1bhsLMJ6GCpZZ957d6aX/sj/jqvfA/K7uTUmHJK9xxrXaW2kcPyjc
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(52116014)(22082099003)(18002099003)(38350700014)(261022105027099003)(261022075727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(10067099003)(261009223027099003)(56012099006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?qtf3vknHE5fTlD+x+Smmw4vwDTca1Pg564Ejmc5e3jtoaVy3+y+ZXZs37EX8?=
 =?us-ascii?Q?dRoNCtL91SkyOTUk/WyqlK5h/h8DaBXgBTI1z2URyT6G4riyT4ffRPTKJQ9T?=
 =?us-ascii?Q?HwBFKhUBjgWa0NxhNf6CFsOJysAAZFh+p0KObPqA5jsv1WGD8LOW/eJ0Zn2b?=
 =?us-ascii?Q?yk9s1tw4hxD3s8BCZM4RCSHU4tMk3v0aQcFxDE45YA6VCSVIBihKc6NGQVm0?=
 =?us-ascii?Q?LJFgMsYLVWEO/82fWpxoOT/k6phlnQ9hDbxbXxY/RxB9i6rz9ls5b2vpNHtc?=
 =?us-ascii?Q?MGWI4KNA8iBqEEbQl6GZEJmQ5iRmZjjIAFnuZ1U8l+g2VFX+b30YfOLjkRqh?=
 =?us-ascii?Q?kLyfseZ9DDTOytIfuL0tnC/en+lx34gtYTmT2loWCT6fNKTrzXw1H8rIVNsN?=
 =?us-ascii?Q?NPXlMg3uwFJk7ZKIouIZQ3dyWAt4/wCfu6/oWN4jMRXC90MKXhn2j8iemdCS?=
 =?us-ascii?Q?uOFshQOVhacgAy0ihVdvwfGqVztUL6D3p1H/n3YfLSi2uO/mT8psZ9jdV6l/?=
 =?us-ascii?Q?NFx6RObA2VNgSWHtI9HVP9NHaW9vvUL1oivTjsQ0nejAsaladZqNeGqrrlXI?=
 =?us-ascii?Q?V+kE53RHzAwBl+E29AIO/HHWwCqQWGqnso4W45+sp2AXVwadneJ7GAIaLLle?=
 =?us-ascii?Q?6u40ZIfl7nsmtBfm7BfSjP0dAo5eVreNh+YE5evk/8RWKB9eSM0IZax/5txN?=
 =?us-ascii?Q?S7HCi3c+EdbkiBXVgzd8Qo1Y2/t1ytVJn/YplbHK2U3Tcdt91SBICaEgLjAY?=
 =?us-ascii?Q?pdEDWWnqIFPhCM0K4OYhguqJo5OgKWqnietE8a/tH86yDZlhivw26OuXa0ox?=
 =?us-ascii?Q?qjnva6uz/GbuY4527t3YkqAoBsI6HLghilYenGiNtan5XeZtWMK9ouPQXa0l?=
 =?us-ascii?Q?uBlIOwIk2rOUn2OJYHlPSrq0OLfWf4ebi9gdmn/MtgK2016xiBJKswsAu3uP?=
 =?us-ascii?Q?D3Ta6Muefkih4pDzlZRcvbsp+GMp59MPyyrQt2RY54yTOwECP3GCukbxKEXN?=
 =?us-ascii?Q?c9VlN5tNAkq15ngx+1xowqvHRBpizP/+eEP6uzKBSfTfhlDOjGXNqWYFLrVx?=
 =?us-ascii?Q?qWD/bnolKDJ+pcZn1+ZCvAOR0JkkmLYeopxIuXI5NVNwNi6qb7cI/PTcwUcD?=
 =?us-ascii?Q?JeoFXixvdhjdGTqqo12Q0RTbnLrGXchhcDJGjRf1ZhOVviJMVSj4gytlQv7d?=
 =?us-ascii?Q?C76jUraapMxYwnvJiorCHn4bRHh9H9h9btYlsbUCgJ4tNp1O0gLTGTUI57dF?=
 =?us-ascii?Q?8omOKI8MW8uUtCBgPMdN/K3XCtrXwt6FKwbkr3EsoapbqulNDp7XdmdKlnk6?=
 =?us-ascii?Q?JeaRC/TOOtiCrR3BRWF7NQJf8CHOJ9HNHDHNNFoxqs8l6UtP1SuNF8SSkMxM?=
 =?us-ascii?Q?2qPF9TE8XV8dZWn7R0UC5unExjDEUF6JI5Lg0vrFh5jT9UqtewLBVSpvEgDe?=
 =?us-ascii?Q?WYGw0VXyI9uzOjxbNDZ+BYUyXo3tcd9M675DhlwOJL8UJgFOdxE3fxHhZYWp?=
 =?us-ascii?Q?HMtUR8p9MwVM2D/xBo6vLH6w+3eAuYj1m0oyongGAGDNZVoUBVeTiCYuOCEm?=
 =?us-ascii?Q?IW8G6Rvw9EuNsTZWT/RKoTiGYuaokem7ON9Km0h8N0W8kl1yUyYAj4wRfxaN?=
 =?us-ascii?Q?E+XK01rlu8oFrd4qQk/x8a1wJgbs8smWOy0IVHsSxRrincIMY1IAmBOKDTwv?=
 =?us-ascii?Q?FOJLn12nbc8oi/wSN/XreFr67xwRcAdoDIeiMSnmWUWsVZay7l966GgPkgAC?=
 =?us-ascii?Q?sQkbQHbZ0V926k+d47OiRdk1YdRAwXA=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 823bfaba-c3fc-4fac-4b6b-08df56b144cf
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 11:32:27.5186 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TRHOBvFNCj3ae+vWwwmskcTzYw+sou+sUOVR0etH3JrmBlfngWb6anXz7PKEkJYxK9On4yNM/NZoOky/HGUm7OkK1whv+UWO5OYrdyJaA7g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0577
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

The watchdog is serviced from schedule(). spi_nor_erase() calls it
once per erase step, but a full-chip erase is one step that then polls
the status register until the erase ends, and spi_nor_read() does not
call it at all. A chip erase or a large read can outlast the watchdog
timeout and reset the board.

Call schedule() in the status poll loop, which covers every wait for
the flash, and in the spi_nor_read() loop.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 drivers/mtd/spi/spi-nor-core.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/mtd/spi/spi-nor-core.c b/drivers/mtd/spi/spi-nor-core.c
index dc9832acdf6..db2eac295f7 100644
--- a/drivers/mtd/spi/spi-nor-core.c
+++ b/drivers/mtd/spi/spi-nor-core.c
@@ -660,6 +660,13 @@ static int spi_nor_wait_till_ready_with_timeout(struct spi_nor *nor,
 			return ret;
 		if (ret)
 			return 0;
+		/*
+		 * Service the cyclic tasks between status polls. A full-chip
+		 * erase runs a single pass of the erase loop, so the
+		 * schedule() there is reached only once and this poll is the
+		 * only kick point for the whole operation.
+		 */
+		schedule();
 	}
 
 	dev_err(nor->dev, "flash operation timed out\n");
@@ -1364,6 +1371,7 @@ static int spi_nor_read(struct mtd_info *mtd, loff_t from, size_t len,
 		}
 		from += ret;
 		len -= ret;
+		schedule();
 	}
 	ret = 0;
 
-- 
2.43.0

