Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA3DF60A6F4B
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 12:59:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PcF+hlHE;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=DbgfnHiS
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6CF0E822DB;
	Fri, 18 Dec 2026 12:59:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZKIx2h-db68J; Fri, 18 Dec 2026 12:59:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 953A8822CF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797598761;
	b=n9xM3G61FhkMSIbnbxRoAEJ9vXbZgJlvDNjohsakhygReIALW3lnFbavhwMupMUAt1lk
	 kwuWa+foPeEYO32h5qxIPs0W+MM0/2wQ0ySilX0XQ5pSEqLvH1yBz/6Ue9JU8kHOlkJAs
	 skAQzfOBDorB41k9CDJhxMxED4K1oaNyeCsRH9runMYPthvP4sWHg5vZYYglhMSrFcSEo
	 WEzcZ7ouwQ6ZKDkJ1RPAvcI9rYHTszT1VovUnVQVWqZkP1xkTf8KpIIACIAmOrReSGdZV
	 dwbCwqM4mXeZGM8l5pDIBi0shLx6swZ/i28XonC2PrKP0C1zgzRrvgKlyaHNUe3sCJw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797598761;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=pRYBcbYKcEx0KNMQIxf1hWBf13iBtu2JEOyenRvZxd0=;
	b=gQ9wc/agvZIw7b510nkbtTCwBSx8J1RsJB6uZdyr62eUDb+CWvLRdO/QNSEtBd6u7m0z
	 cFIOq4GZJNx5tKQr/QdXXhz2R6yF/dLT4OBYdWsvS6VaiYkgKpSfz5C9lwZQq9KRTbYDb
	 NcVviQbtgEK2zAyZqSxwF9y1YcMFNSq9uazINC61yyTclZTxSGDyNY699U3tHasj3xzhS
	 2kSDQ6RAQNpgRXd0pAZmZx6+04f+bmQAU1ZiD3Nv3tVQAOc2MOdPOVHgEvUdRS6CP70NF
	 S8My3Ue/DEqlUPBNHTuxlqA+SEwGUjoSYc9q9ijN9R2V5gV8zn2r0WCOSSaxPIyDgJg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797598761;
	bh=pRYBcbYKcEx0KNMQIxf1hWBf13iBtu2JEOyenRvZxd0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PcF+hlHEYs6TLlf6ldVGcPxVvN8lWALFgxusztf2KD1edBlsvradTbI4pbY0Fkw6w
	 jhfFyfKwyknmZj6phjXIMcQ7pKp6jx0D4L358Pp8tTraYVDfWDbcJnfZBLC0ZmXvbF
	 vYWhDsmX40mAS9H8ehulQtii6DTiw1c6RXDrbFVO4r4JwRR5eRikSgm6XVPLYYTNzu
	 M5vJ4fkocXp4v+HQNZ6/EIa6LvSmvOdaDt18Xp4nkTvOqfb9oqa1FADq3uvaeV3Mgg
	 Uag4dhF2TES12bso9Z26AeaMGJYQ63QZvKcmqDdZDJBHObtpfV1dODlzwFmAFncQFi
	 zz7ZXa1xKI6ag==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 953A8822CF;
	Fri, 18 Dec 2026 12:59:21 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id E1880364
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 12:59:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DECB440D3E
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 12:59:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cgG1Rd7fnV-r for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 12:59:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B8F7240BDF
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=vladimir.oltean@nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256
 header.s=selector1 header.b=DbgfnHiS
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B8F7240BDF
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 12:59:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pRYBcbYKcEx0KNMQIxf1hWBf13iBtu2JEOyenRvZxd0=;
 b=DbgfnHiSZ+WOo1MEHNVBhf1WmNp0ce4ZXgo44lMwLV0ElQz3IHKTDaSFpHoxGu923onBPoC5Rs2USx3UYEPCop5YTUPvxS60mBRoDiLHC0fZDZmlyvVPmPg77UfYLVrNjel041iHWROO1Q/z0rsA4m9TtNeV0suuaGv2c1PRea4R0DVJiovfi0MITe0HjoxvxWbnw+kbV0J9lMwRqE3RrckYP0vfF7Pt9DywQiD5Yqdhy3/zXPjBD7TgotH+0VXWcyg5jQZRchQ5r06RxXSe/+BfjD5TB2EhVluDCD/9ShQEcKfiIH9mSVKOV9nH8hwqtB1Zea1WEWlDBuDsA5ZIbw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM0PR04MB6900.eurprd04.prod.outlook.com (2603:10a6:208:17d::10)
 by MA6PR04MB147477.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 18 Dec 2026 12:59:13 +0000
Received: from AM0PR04MB6900.eurprd04.prod.outlook.com
 ([fe80::7fda:8431:ca1b:b023]) by AM0PR04MB6900.eurprd04.prod.outlook.com
 ([fe80::7fda:8431:ca1b:b023%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 12:59:13 +0000
Date: Fri, 18 Dec 2026 14:59:09 +0200
From: Vladimir Oltean <vladimir.oltean@nxp.com>
To: Vincent Jardin <vjardin@free.fr>
Cc: u-boot@lists.u-boot-project.org, 
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>, Peng Fan <peng.fan@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>, 
 Tom Rini <trini@konsulko.com>, Fabio Estevam <festevam@gmail.com>, 
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>
Subject: Re: [PATCH v2 2/2] pinctrl: nxp: add the Layerscape RCW pad-mux driver
Message-ID: <ayUt7k-deBXMIofv@lxl00025.wbi.nxp.com>
References: <20261214231819.4099429-1-vjardin@free.fr>
 <20261214231819.4099429-1-vjardin@free.fr>
 <20261214231819.4099429-3-vjardin@free.fr>
 <20261214231819.4099429-3-vjardin@free.fr>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214231819.4099429-3-vjardin@free.fr>
 <20261214231819.4099429-3-vjardin@free.fr>
X-ClientProxiedBy: WA1PEPF00005B95.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::632) To AM0PR04MB6900.eurprd04.prod.outlook.com
 (2603:10a6:208:17d::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR04MB6900:EE_|MA6PR04MB147477:EE_
X-MS-PublicTrafficType: Email
client-request-id: 17919e80-39d2-4771-bc45-161d6315a7ac
request-id: aaa49510-d1a2-49b5-3138-08df5d06b749
X-MS-Office365-Filtering-Correlation-Id: aaa49510-d1a2-49b5-3138-08df5d06b749
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|19092799006|10070799003|4143699003|11063799006|261009223027099003|3023799007|4133799003|261022105027099003|22082099003|261028144727099003|56012099006|261026121527099003|18002099003|10067099003|261026140227099003|41080700001|15866825006;
X-Microsoft-Antispam-Message-Info: 4/gTT7M5+9A/esg6jRfa+T9uatL8FosdGiaVATDMmCw/ZsTZIzK6YK7OgZ8VztQIoP9qoSbGiR0YZ+dYMEodQ42zKZ3FY4q+dX84AZ32FdQwoO3oSkBYgUzfJGZcFRYrDX2drBQxgT9TF4HD9bEaRDqF1hE9nkUXpAiHMIxIOltimWfeHKZ3A6R4Np+EstlMpybccQ9RVyp97DFFcgQ+ZgRzMuVTn8U4NWRdeH2CDJM9jk6T9LtE2HTjUtu8PqmUT3MYiB7h1auvf2H8LnCTnlsQLef2Oynj+kQ5Dw7SrIX1xT5QqFQ2mDHmKy9xaSqCOmZOG7SkFeJ/18BfnL0zyJHxWLa7nBPjNqE/WGjtJJwM1HHmkGWnntPPamyU9FgNB0p21Pxgmv1BV8/xl3xl6mN6sFQaHW1m6hrblQIZSujnup81ScgIcw8Y1Qqpzv1B8qptLeaBKcOBR8k+k5ajnPJ/ALVbFOgsjNpx8P1nm9/nGm/QQvhMsCw90yHpdRgW0h9jcSYEyGDTfJtov/vht71t8TRUipisUxz761ogS1TmViYX1EGhMi/JUw+8LLKnVlZJWX6GUNkNr+Iw+ytq6iiXQMNFw7QPDFwMoWY7hMLp6qeC4HKep9BJ76E3U669za4tVpxB+r694KeDhBMUQmsm06+VB2u5jQt8teJBBNBcNPlDFzaSPLsIJ/nHgZVG3cezdgTMw6vFIXmO/kvBZw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(19092799006)(10070799003)(4143699003)(11063799006)(261009223027099003)(3023799007)(4133799003)(261022105027099003)(22082099003)(261028144727099003)(56012099006)(261026121527099003)(18002099003)(10067099003)(261026140227099003)(41080700001)(15866825006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?aIometziIh10IEWxN1fPi//0g4tLEZYaTzO2wuIDZPHNb9is9yIwZMAVzlIy?=
 =?us-ascii?Q?JLhoCouGt0U80SKU8ttJm+PBnNysZuwhwww6iwrAbU+2hKOUfejbE56GdGc1?=
 =?us-ascii?Q?x5q9f5u6g5P3A6CmFz2cF1mtBPp943t4raAPNcSDmth1Q5Blz1b5UdmIVlXw?=
 =?us-ascii?Q?eZw58D1LDbBs3seO2ley6vK6Z1sCVVxOaSq6C6A4fZXuVVYyKwfxct5WHs17?=
 =?us-ascii?Q?R5F8gQd8cQ0tlpNg/PqDp5aewsqg+/QXvll50K87osOZCJsh889QmJXbZZVP?=
 =?us-ascii?Q?U0IbHk0M8i4a7tqd/gg4exC/yGCnnPG/bjTWeoE4AFSEuLE1tVPTgto7cmDY?=
 =?us-ascii?Q?o/+CyyjWnJCk5lwa2jVGXSpo5KvcFWJ+Ypnk7WxG42OiHNK3yeTdx1MghoQr?=
 =?us-ascii?Q?txyOIXXhMF0b5ZBaRG/8wtF8tfNyeIdNsiU4V47wga+BukHR3NLMUl8mrgEY?=
 =?us-ascii?Q?g7KPzypLy+6hpwMoas1rtj3GOe6cBKVwZauutZ4fT+ab1wyzHmYsAfowqjPJ?=
 =?us-ascii?Q?ha5TQ/m5//YERzD5xn0W54JMX2YXWB+PBxbyggY37qKMKbB+TkdWy9CX+moA?=
 =?us-ascii?Q?TqQQdVl6Cr0KjN1kXmghgoZ15LTMG/GuIL6cS8AoTnPiWA1ypoJEWpSQS1Ze?=
 =?us-ascii?Q?8R1Ggyzb8rw9xSZBw8vYTIGMH8/Rx+mpizAybn27ywI+AsCN89rmR+jBpaA9?=
 =?us-ascii?Q?G+8rCA3WGUY+Fl2MZsjWNZtCXO+4/2cx8lRAMmL9CpnxhiRdYk51OXlzCmpq?=
 =?us-ascii?Q?jkYY2UopVWZ3H8FnKN1/Mc57PSb3pEABQoTuzTFvTwJCq4qhzGFBa3WYzKfy?=
 =?us-ascii?Q?q42eUPHFyLRBXJLlUNke5/+EMpWDRm0KRkJbHUUz7e6TxNLuflcYt2AVrgqO?=
 =?us-ascii?Q?uSOAzI0oglQb2REOxRGmBezUAb9XkcXfKzPWs/IlXdqVr/Mjb0L9LxhAIAjV?=
 =?us-ascii?Q?LQj0a20uZiCTxpjaXG3x6ovZ7qEqfyjfZ+rBCparPjYljLvZxSgHS1ez0b/S?=
 =?us-ascii?Q?dx5GBkrW3HyjZQlR23rIiWb0id3zmFJwa7OpkwdT3ABPbw/oNUG5RGGc4a4D?=
 =?us-ascii?Q?HFHGvdeYylyLvmRBayh5Nz3MMNKLqeFiTOAtAwHdbvmUnMztz4QYaT4iV60B?=
 =?us-ascii?Q?GayLqt+rvThpqIZoXpafoeXPfVMY9zTY+q+RKvCAwUeV6tgFyx0D9SqGrqXN?=
 =?us-ascii?Q?L/1hWKesmhSAzVgg0/QK2w+m+6iHZAo6vcIRG49S5xNden+j8MwKhEbj3AT+?=
 =?us-ascii?Q?+NUsVm/7eVnG115bCUn5flthdwFwGjrn5tiYpoR4lfrSUoB+X6HrAug8sn7l?=
 =?us-ascii?Q?qDZBbIUvBZedmKb8ie2k1IRyjSrSpt1hATqTXZ3Kp2gXpM1tq/sFTFmugCVq?=
 =?us-ascii?Q?H3WRnqtOXu/Cx+2EhAs5GvHygLQ3bh4a4h+Apwwkf1EG+xWGucwH92ja7/z/?=
 =?us-ascii?Q?LmXHsZt4obcZxveLengvp5w0W28vl5eLEpl6yqCmPCakRxvQdKyNflBQzr/v?=
 =?us-ascii?Q?dcEj4qevu4qLFiLUaNUThY7ZoD2fNzAmCxg4t0ukTUW1v709Ed6zFll/rQUr?=
 =?us-ascii?Q?Hxln155ZhUPnCgD1tn2g6IGasCNm6McXKmvkFyZpnIdIkTJs12vMYpVjsrLV?=
 =?us-ascii?Q?LqF077Pad8dgD99Qt3rLp3fXLY2zgiFm1vNl1fzAEwN744KxCNgzyxlXKuks?=
 =?us-ascii?Q?tf75ECcs/kUCU4jDuzdVl/WRFRpgSzAeWPAvXiB0RpUq7HAm3H+d60aVK1X0?=
 =?us-ascii?Q?ENflq2WALd5jBR6QWb45rEmkgdSEZywSf4eZYarbdgHdMFmWPeAgiI2QTyHu?=
X-MS-Exchange-AntiSpam-MessageData-1: A9LdDIlO6SsZ5A==
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aaa49510-d1a2-49b5-3138-08df5d06b749
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB6900.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:59:13.7658 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HIB9iukgjmXW8tweVFqec15ILQyc8M+5fYEjDDk65Zp+PoiTWgfiuySET4QfPyfaCN5pDnEsik/+uUTehf8nHg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA6PR04MB147477
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 12:18:18AM +0100, Vincent Jardin wrote:
> The LX2160A muxes its IIC, XSPI, SDHC, UART, IRQ, EVT, EC and USB pads
> from fields of the RCW, read-only in RCWSR12..14 and RCWSR27 of DCFG
> and changed at runtime through the same fields of the override
> registers in its DCSR view, which read 0 until written.
> 
> The Linux DTS of the LX2160A, which U-Boot shares through dts/upstream,
> drives them with pinctrl-single on the override registers since Linux
> commit 8a1365c7bbc1 ("arm64: dts: lx2160a: add pinmux and i2c gpio to
> support bus recovery"), so its first pin state clears every other field
> of the word: a board whose RCW programs a non-zero pad mux loses those
> pads at the first I2C probe.
> 
> Linux has now a generic Layerscape driver for these pads, a child of the
> DCFG node with the fsl,lx2160a-rcw-pinmux binding, so let's align
> with it.
> 
> In Linux every change goes through the RCW override of fsl-guts. U-Boot
> has no such driver, so the override is done here, in the same way: read
> the status register in the CCSR view of DCFG, write the override
> register in its DCSR view and wait for the status register to follow.
> 
> Signed-off-by: Vincent Jardin <vjardin@free.fr>
> Link: https://lore.kernel.org/all/20261118-for-upstream-lx2160a-rcw-pinmux-v1-v8-0-d01bc837593e@free.fr/
> Link: https://lore.kernel.org/all/CAD++jL=UmhmFCZye9B8a8mqZ5UfnaERPPBo+XE8qEz7_MWKC2g@mail.gmail.com/
> 
> ---
> 
> Changes in v2:
> - Drop pad-mux field masks and the check of the override: it is
>   only called from this driver (Vladimir)
> - Build by default on LX2160A and LX2162A (Vladimir)

Reviewed-by: Vladimir Oltean <vladimir.oltean@nxp.com>
Tested-by: Vladimir Oltean <vladimir.oltean@nxp.com>
