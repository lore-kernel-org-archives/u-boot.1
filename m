Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58CDA606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 01:37:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qYJ95o0P;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=j9TZdvOa
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 346FE40707;
	Tue,  8 Dec 2026 01:37:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mqU7Yk1M0489; Tue,  8 Dec 2026 01:37:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 70627406F5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796693866;
	b=lzR/NT+k6ZINZmbv00fMjsDn98uUQLspCyE8pbbDhfJwelipEohmaKJ1DSZkPktYYvnb
	 /ZrVrnionFXFtV0NHIriiGNcMTdWOlIkaIvaJTf+SqncTYVe6wtsP43JYbDvHBDPMhH0n
	 r5WXFHdH7X3A6qwXE4r5f2QKDf+19X1GiFk9ylGDbYwROQfRaYwpWZ+/loqR029rrqKzb
	 r+SsWLC1wguYROHd8Fl14NVwa9nrWiD/DsLrT5w9sPF4agZ/gqqtb9rE/8c919j4HiRSk
	 jZaAKVU1CGc7KepuQYgR3ajs1OpXRHe39e4OKd3bor2/XJ0zdrKlSdvpAU+oFsFcD0A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796693866;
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
	bh=RbXCZs38rwLRft4yDUTjGvCpxjcxgQUQg4FfiM+PPaI=;
	b=EDFQsxZr2aPNCiBEV+tdzr3oEnwBtG1xfejmZIFfFJZ9gcBiL8oHU0cbLBs1hvjMBhLd
	 cEDBTXSJKnVJB3inJBFtm2RzvGB8B+O1QyvpgCCXfap5YugOfH10ee2rZWvJSv0h6fWqW
	 /XgM89G6I9qZi1OUhkA9W6XxskT/pL8VeHI09hdX2Sc4a2/FBvinIzJR4AQAQyeWCWWVx
	 GFoMpw74rRMcwMmqOClJhAmNj7b08Ss/3QedAWoFQyA90ANO5iDvPFkOsoEOTPXWGaZBi
	 yvSqHiwx+KRJfbLR/q19oXyGQNPR+rnvfimz7cTA4YCidqbEdLhRYDv6B8aHy4NTm5Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796693866;
	bh=RbXCZs38rwLRft4yDUTjGvCpxjcxgQUQg4FfiM+PPaI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qYJ95o0PHVYRULLXxQWSzBI35WK/hmRVfKaDLKb63XSrNSarsiZ17IcB4fE7Rh3oN
	 PHgD8Yi3beMuJSp5P0DnB/1MSFt0W6GXeFydRE7Q5NksVZuHGx7rzv7ga5yIzLe3lR
	 vTw3RPYB2HL5i52o0THJB/d5fkqZaRVLADoT/nhANL6SU3VYA9KdVQHsLGPImaOWe1
	 CZQbcShBATC2IjEhk1DEa0N++aVuyaYf0uh2tMZJGscaKu/j8nLneWUfEnXZ9WRuGy
	 YIBgDlCexiVLb+GfpMBUC4d9zpxvPOqXhPrY0YZKbUSyKBH066DQTTe+G0hyj7l/56
	 Vxmz1Q/vBnTJQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 70627406F5;
	Tue,  8 Dec 2026 01:37:46 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8CCCB1C6
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 01:37:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 72CF680E2B
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 01:37:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gImgye-EHRwP for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 01:37:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5E31680F29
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
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=j9TZdvOa
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c202::7])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5E31680F29
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 01:37:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RbXCZs38rwLRft4yDUTjGvCpxjcxgQUQg4FfiM+PPaI=;
 b=j9TZdvOaUp2My0enA2JwxfcT4AJvbwoDjYIBW4soatUAYdKLj99sXEiy1Y7HvVggWn0vTDAe629Vnhun9qK9tCzRenfA14NbhrXkcMO5ccJHzc9JT6phFBrZpBsGYk+CJsh73AfH5CjdsyiKTmdDT/6V9UfUsV7yKkZ+gyuhAwyBAYnpG06uf/xXBmSX2lQ0Wqwk6rrHch0mVH+8HKamlYB6CJMGfL0HXa5P4UGKBgiEUVZGmuwe0rwXcfl/yYqzc4rwMdzqGsbNId2WHhl25CKngp94Rxx4OO0oDAatSoEsIWXOzJUL6TOCgqiNMmzQ6ZYKfLj62tOyPdZ4owShJQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB7PR04MB5130.eurprd04.prod.outlook.com (2603:10a6:10:14::32)
 by PAXPR04MB8637.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 01:37:37 +0000
Received: from DB7PR04MB5130.eurprd04.prod.outlook.com
 ([fe80::299:61d2:8995:f85b]) by DB7PR04MB5130.eurprd04.prod.outlook.com
 ([fe80::299:61d2:8995:f85b%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 01:37:37 +0000
From: ye.li@oss.nxp.com
To: festevam@gmail.com,
	u-boot@lists.u-boot-project.org,
	peng.fan@nxp.com
Cc: uboot-imx@nxp.com,
	alice.guo@nxp.com,
	ye.li@nxp.com
Subject: [PATCH v2 4/4] board: nxp: imx9{5,43}evk: Enable SCMI thermal
Date: Tue,  8 Dec 2026 09:42:28 +0800
Message-Id: <20261208014228.2025706-4-ye.li@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208014228.2025706-1-ye.li@oss.nxp.com>
References: <20261208014228.2025706-1-ye.li@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR02CA0007.apcprd02.prod.outlook.com
 (2603:1096:4:295::9) To DB7PR04MB5130.eurprd04.prod.outlook.com
 (2603:10a6:10:14::32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB7PR04MB5130:EE_|PAXPR04MB8637:EE_
X-MS-PublicTrafficType: Email
client-request-id: 774401af-bba9-4adf-8726-f779b7e80990
request-id: 1a2e55c5-790a-43d6-4385-08df54cbd709
X-MS-Office365-Filtering-Correlation-Id: 1a2e55c5-790a-43d6-4385-08df54cbd709
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|19092799006|376014|1800799024|23010399003|366016|11063799006|22082099003|18002099003|10067099003|261028144727099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|261009223027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: Ftb88WbqGjGi6qiScnlatTTSfmZG6jzN7e4PrwPXu07wgZFwcbb/cJk6wus6MVdY4NKRV8nF9DtSX/fhed29ErtKjzBZOATOPrv2GExmoPf3agi3qHMFU7/rTwvp995ZDL+aG4g0Xh77diQMgUNDPooGqin7HdTATR8weoSTXCtQIg5fzGzrCD3/OFPJ7hnmgR55ssx358ZGD5qtR1FJdZ077tEJDh47Gyqrxf8SpwoJQWGX8Sh86OItw7UDNiSwbwPXpyavVYN8FvW5Le2otpEQnHFk/KOsGbRoA7KRTLkP6dq7+w9uUrMlW9aNUjRSCPuUMR4JhyVvdEg+59wI/E9R1SzPOY3fY05tos6PG/vnoNY9r6mci9PMcY0T6FlJrmr7o0YkKZO/qCTBdqVrXSUZMpPhmt+ChCZ4zXVqxWIikmpO55EuxcUvyHc5F4NdUOMJAKlNJZfpLr6JeBeTDGZuTgAajdIghU5R7+qs6j5HpZEpr4nUx3aMmyR3cYLlQLHKwUP1m/JTn68xPIFGJTWQsB82uX+Aydt1MZ0kHkxfnOBwhW7aXeNbDa2Ce36SQx9DwlyBny/BDBbjvw2MLJoIf4WiiiWBqDgahj9ep+pSFaSPq2qxB3Xi8MKN1d09UdUAr5yT5saYScrQXSirQPGauU/H4fO6yFKPMcIw7Bc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(376014)(1800799024)(23010399003)(366016)(11063799006)(22082099003)(18002099003)(10067099003)(261028144727099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261009223027099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Ubk6RVlrJjmByEqsfrpWJgdYdt8PqhaILlTPnhLPaHUtYelI4tNhCNrEaEVI?=
 =?us-ascii?Q?+rn0MkGwcrYXXG923JJl125jP4uyvYFBrR9n8CZsiBTqv47PSVVuLCvpbp6i?=
 =?us-ascii?Q?rMyGI4ngMxE8PdDdgdg8G6OZ+lUeyjrxcEpFM2KSQP+F9w/5wjMzjCbvi88r?=
 =?us-ascii?Q?Xds2bl5JhhlMGJplhpy53a0kWALjg0sZAi2Bs/l3SkMFUR3VSSzIdxjD4J0b?=
 =?us-ascii?Q?B5Wq3s/QrIEUnPDT/cGIY0HPVIzkXBPT9k87y/Y8cTLXXDfp9D0q90WQlko5?=
 =?us-ascii?Q?qJ6Gj+rvEr4jZ61uAZ10AeE+JHjNtBjdLNdBgXfDQsrF68xZyo+RFY2UcqhZ?=
 =?us-ascii?Q?f6bIYvgCDh8Fup6p3N4nu/uuppizGrfOS0BvMfp5KLgZfpjGshGsgeDpyAni?=
 =?us-ascii?Q?IyseOkpxVfj9R2D7HiIkW6kCCAGwD5WjLRr/BCdk1KoKu2tCxMbbx/voXG1b?=
 =?us-ascii?Q?ZitRqPEiNsPqlnS7AzTU4Ee6WJ5MgYVJUk6CnRi5oW7AirUySmrHnseYDZGD?=
 =?us-ascii?Q?7amDVpX0V5ANxBPF5zR8PqTtp/eF0vXeZIvjz0o729sp/O7cFimzv86ObOH6?=
 =?us-ascii?Q?e0+YbqPHYBCwI2xI9VwUVgS3wpd7LPuJSgVeCtYMk8KO0/KF1fezWvbSSd57?=
 =?us-ascii?Q?TklSZWFztUzTlhBtcE8P6NEtkxG3eLJE1mSfVR+msJVH3/WwOx0+zGaUUUjK?=
 =?us-ascii?Q?Y3qqgqAOwArvcTqXHI5sJAP+Nj5EZVeBZrAcGcjbIdBE5Ml9ydsUM3QDaiWH?=
 =?us-ascii?Q?bunnXvdfQTVXthkJ4saaXIDkWtTTTUC1flgDkDRbzTtatLbeblvtYucjfGtn?=
 =?us-ascii?Q?ohWYqHai8B9UR/lzaO+wSKHvy1sw0RxVnQs6Pn2GFZIBXBnmy6oKPI3fGkNI?=
 =?us-ascii?Q?IRzsnO4DjQNXBv669b1T++lHVdTuido6p5gj0IxjmiP6s7/HIFC8qQadFDlF?=
 =?us-ascii?Q?L5PKhYdIpWxD+3hXjy1T0Q0MscABMR27Pq8DoqvMIUgXo4xvH4klTV0kUq0J?=
 =?us-ascii?Q?D4+xlDcLxaHXJbpN/frBqu/4lX02Nxtgw6oDDLIbRXqseZ2wCsAZm3tH3GGz?=
 =?us-ascii?Q?KjXVIcwZ4iQXP3iVxGTOdUrnWTgq7zANOSfuKYaoCvtdEpfFiU/OTCNYPIwq?=
 =?us-ascii?Q?3cnbZsDuuIGW1PJT58TaxTpQckj49vL8nN0thrXCw/f5llif3B2+ow4fbvqT?=
 =?us-ascii?Q?8gFiqC9s0kKE9QVbI+EyDldWwrqO0ftcZ8bCAm2XcmlD/9SvW8jIPCJ4Ixur?=
 =?us-ascii?Q?aKiQES+jYocxOZ8cceS5aU51Yeye64UY75xbw3VgtGh6BAJ5kw4rrmFHTxGq?=
 =?us-ascii?Q?pcEefrkEGuUfus7nvw3suDpMv3jHOpp95WMVM+C8IWqakCcbo+/lxnCiXmuk?=
 =?us-ascii?Q?eBs/zCOXyiv9JWVLPok+8Sk3C0sue6EPS+hBRX/HHN+2UibyyyPQG/4NflqT?=
 =?us-ascii?Q?uwrIZ7YOLzPMkSAbJGBp+g8vBsZhrntVxAMC7Yl/mnj7uaYqINO3gHPC/RUK?=
 =?us-ascii?Q?IMJYPuCKwp02icNjA7wqWb8Vz87RabgzqS7WyiZIS2Ur0hAywQBGGcgC4m7v?=
 =?us-ascii?Q?ecXRea/BOP2VQ1OgpiQ9VQ4G131E+AY8dNHLcZXrtjspsMfAFNMKUkjjEclc?=
 =?us-ascii?Q?jp5ZIdOdre2gWdzmx6ekUIE0/NaOELrmKHo0vhTLK5JvzRP2HQqFkZqC8nw4?=
 =?us-ascii?Q?HGq9TaUr/NNv9b9eromxlhw68xJHOVf3YaYLkqrL38VUwTe7JRYEpJpO4zek?=
 =?us-ascii?Q?yIzNnkOA9GwgnWmRTRqkOkN4OfdsiH0=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1a2e55c5-790a-43d6-4385-08df54cbd709
X-MS-Exchange-CrossTenant-AuthSource: DB7PR04MB5130.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 01:37:37.3974 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 380Qs/yPLvvrjP7VcnrSsanch8NeaUNn6tehEjYOabXC/sKz69lg48hqEfCvdDMFiuQT20op570FB6rMPhAZR1/kYrPu2Mo4MbKBt4aLriE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8637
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
	UPPERCASE_50_75,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Li <ye.li@nxp.com>

Enable SCMI thermal and sensor drivers in u-boot, and enable temperature
command to list and get temperature from thermal device.

For iMX943 EVK, remove unused CONFIG_SPL_THERMAL as well.

Signed-off-by: Ye Li <ye.li@nxp.com>
---
 configs/imx943_evk_defconfig | 4 +++-
 configs/imx95_evk.config     | 3 +++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/configs/imx943_evk_defconfig b/configs/imx943_evk_defconfig
index d0d1c0d98b1..7e383011342 100644
--- a/configs/imx943_evk_defconfig
+++ b/configs/imx943_evk_defconfig
@@ -50,7 +50,6 @@ CONFIG_SPL_SYS_MMCSD_RAW_MODE=y
 CONFIG_SYS_MMCSD_RAW_MODE_U_BOOT_SECTOR=0x1040
 CONFIG_SPL_DM_MAILBOX=y
 CONFIG_SPL_POWER_DOMAIN=y
-CONFIG_SPL_THERMAL=y
 CONFIG_SPL_WATCHDOG=y
 CONFIG_SYS_PROMPT="u-boot=> "
 CONFIG_CMD_ERASEENV=y
@@ -65,6 +64,7 @@ CONFIG_CMD_GPT=y
 CONFIG_CMD_MMC=y
 CONFIG_CMD_PCI=y
 CONFIG_CMD_POWEROFF=y
+CONFIG_CMD_TEMPERATURE=y
 CONFIG_CMD_USB=y
 CONFIG_CMD_SNTP=y
 CONFIG_CMD_CACHE=y
@@ -134,6 +134,8 @@ CONFIG_FSL_LPUART=y
 CONFIG_SPI=y
 CONFIG_DM_SPI=y
 CONFIG_NXP_XSPI=y
+CONFIG_DM_THERMAL=y
+CONFIG_SCMI_THERMAL=y
 CONFIG_USB=y
 CONFIG_SPL_DM_USB_GADGET=y
 CONFIG_USB_XHCI_HCD=y
diff --git a/configs/imx95_evk.config b/configs/imx95_evk.config
index 4c2aa2271c1..4b1da0e7435 100644
--- a/configs/imx95_evk.config
+++ b/configs/imx95_evk.config
@@ -69,6 +69,7 @@ CONFIG_CMD_MMC=y
 CONFIG_CMD_PCI=y
 CONFIG_CMD_POWEROFF=y
 CONFIG_CMD_REMOTEPROC=y
+CONFIG_CMD_TEMPERATURE=y
 CONFIG_CMD_SNTP=y
 CONFIG_CMD_CACHE=y
 CONFIG_CMD_EFIDEBUG=y
@@ -149,6 +150,8 @@ CONFIG_FSL_LPUART=y
 CONFIG_SPI=y
 CONFIG_DM_SPI=y
 CONFIG_NXP_FSPI=y
+CONFIG_DM_THERMAL=y
+CONFIG_SCMI_THERMAL=y
 CONFIG_ULP_WATCHDOG=y
 CONFIG_LZO=y
 CONFIG_BZIP2=y
-- 
2.50.1

