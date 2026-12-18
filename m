Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C68606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 21:31:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=V3EHOGYm
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DF255826DA;
	Fri, 18 Dec 2026 21:31:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WdqK7cxbbsaU; Fri, 18 Dec 2026 21:31:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1C7A0826E5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797629462;
	b=JaMCgjjWcaJ4a569qOMzILk6p+9uPXF1MY/kGAy1b27M2nfBA1Lz89wNpgIJQk99jahS
	 syAt+vz5iUVv31y1DCTwAJ4Y9LctInYXTapPaHOWyP10J07MOTbFC+8llvHG9aKSszcwL
	 hBAHSR6hwk5oLb5lQ5R0jQgoW5/p0iu+l2DfDSrzKw4i2hP3yPgpk9RZwfRhqzyqFxUaH
	 S8Wb9CfrlwquaVaxPtfk2tF15DXCrU0NO9XsOxDZjHEtEqxa9TZJjD1ZFcYPQ+jPlFAXE
	 VkSQPVKLg3cvFW/gB+D95oZ4h53creF2x+uCLDpw3HqrfxFHfXVhood6A9beUOcaB8A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797629462;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=cCt0fMxYl2dGIT2YWczGhz1KZYhkKf0qUSPFsOO+wM0=;
	b=jdwFw+893r1hzwvJDWbcN79pktdwzK0IPcjsZDsy1iFpjWAyz2xlvhtzNON9f0wi28fH
	 pSVMAeGOFGy5U+oBc/OwBeanU+uspW0eU93XT50CybUyhVLNNC5D1vfn0iI6GpcQNe9sW
	 JaFd+gtRRAEvo8iyvRCBjEIQ6/9WRbHbI2kXbvmJW/mYt2TA+ochQOPVevJ++0BBOoaJQ
	 eBP7/JbPUWgs/vdPP+7Zec/Dt5tFw+CBaEFMxl83TGTg+qxQH933ttEKXIulwr6Lhg5tb
	 ep4+ia5MibExqzXJUBLUOjkyCQALd4bIMGWtbBmo+BDj96YXgxLsCPz+huBW/eZFFXg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=starfivetech.com;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797629462;
	bh=cCt0fMxYl2dGIT2YWczGhz1KZYhkKf0qUSPFsOO+wM0=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=V3EHOGYmXNI5x34PaNe7kRnudjevk7h7juxJO+7qErXH90LSnH1/rumouEiBhewrM
	 3HEHjpUsNuNpl5GfU0+2osGwZv7IRRRzPf95ZHihqFsKjfDgU4FuEI8I2NGspGZRrV
	 di6V64EXLiaWtFTy6qBr+uMYbf5Htd4CmsmzxwTojzyyaThfUQEezO6oGvGgJlDdFX
	 7xHRfdr+C6NREjl/yORp3ubTr9A1FDlXdST35HO/u28O3Cz/LsW7F6ZUKSapktdud/
	 ULz8i+jpKBtIMHMiutiJmm1eYRh+JC6m431B0fJgq7FrbXtHy8GucG4OHPReWxKLL6
	 ONmzsOFMehLgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1C7A0826E5;
	Fri, 18 Dec 2026 21:31:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A2B659DF
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:31:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 88A8C82542
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:31:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZmP5NckRP3ty for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 21:30:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1A076826C0
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::72c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::72c;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on2072c.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::72c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1A076826C0
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:30:57 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0838.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1b::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Fri, 18 Dec
 2026 21:30:52 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Fri, 18 Dec 2026 21:30:52 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, tim609@andestech.com, leo.liang@sifive.com,
 me@ziyao.cc, minda.chen@starfivetech.com, hal.feng@starfivetech.com,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 0/4] pinctrl: starfive: Add the JHB100 pinctrl and IO-domain
 drivers
Date: Sat, 19 Dec 2026 05:30:30 +0800
Message-ID: <20261218213034.3992554-1-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ZQ0PR01CA0020.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:2::9) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0838:EE_
X-MS-Office365-Filtering-Correlation-Id: 4ad0a9e3-a918-463b-4111-08df5d4e30b5
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|52116014|376014|18002099003|261026121527099003|38350700014|10067099003|56012099006|261021123027099003|261022113327099003|261028144727099003|261026130827099003|261021133027099003|261021130227099003|261026140227099003|261022105027099003|261026135527099003|261021135927099003|261102123227099003|261022115727099003|261021121427099003|261022075727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: BsMNuzK8Xjcao+8UOj4GdhUz2RWMYAHyvoFzyyFE1GJiO5+J3o2tYP+IMi5cfFVx60c/lpMZ9W9aqKVX7RkZrU0uVTyRTA0d9HeULii7lTf9CpKXZOU+qj/3oxBbvKg1CK7eTolKnsTPMkFfV9SnQF6NO1UWNkVUZAeNg/RhY6utXmUmFMZLO1FnUBuENfYKtbpKSVRtn/+HHRoiR6N7Usyztau7aWGkcp4KNmOKQwJGMZbdryP/dbgvxTBiLAeWPg9gC/Wm2vFacDgzCe6DVjk2SLPQCYN8SWzU8sC0CUH3Dff7Exfu8G6+qyS+V1hHzTHtegKE1l9ywcWxW7fnSSRIt5OB0dDXkjfHU0FGRYdEFe1Wr2WLuYnyC3kuk4dSfo8H1z79NnANbwqKO0Kel7I08oh3mXVZYxuUkoSl2CVExceJ+VLRNXguzYYOvS3zj6pQL2OHCW4Dx5uuyDk0Z9H1WkkZ9VukWoO6WQY5EnZ/OQs6npiEdQJ6TA9Ch4o7Xi0IkI+OkCwtjvv//5VDh1P8KqBXnoDD2DDrtTQi/T77aYuT/hwvYw2vmqbzAHcf
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(52116014)(376014)(18002099003)(261026121527099003)(38350700014)(10067099003)(56012099006)(261021123027099003)(261022113327099003)(261028144727099003)(261026130827099003)(261021133027099003)(261021130227099003)(261026140227099003)(261022105027099003)(261026135527099003)(261021135927099003)(261102123227099003)(261022115727099003)(261021121427099003)(261022075727099003)(261009223027099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?24x5iqGMGIVxxMWwUBobfw91FePtHYjo9svrBY3ysn6e7RnLUZvFqUtm0QV0?=
 =?us-ascii?Q?fGDMNurO2oIt0gA9MLuU5DQ2fXgld39AEdrSwFPob6h1Bsi7tV/c4aNfY4fl?=
 =?us-ascii?Q?UUTe/khR+4SrHBQkOaHudz7zYa02kH+uoUqXmiKmPG5Ezsx++vVfD1nmJnpP?=
 =?us-ascii?Q?jTTTfDzZLCsAEEXIUOuLxcOKGdOPTUcAJdMmoJXOdpye1cC61vlDjL0poSld?=
 =?us-ascii?Q?+l9v6e6KOwzow7XLJmm1d73NLoE/iG94o4CFI8llAkC99Nuj92ULQIprK0xs?=
 =?us-ascii?Q?5Z1P+mSn9pEf1ibcy0OasR/VWZnCp4NaLaXUUKI1zAvQHFyIjzfv04cnr6+g?=
 =?us-ascii?Q?h0aIJ3daeytG+ozVKGoE11ApoHfBFO5RFNPEm6/x16cXnAq8r7ub11TN6eMA?=
 =?us-ascii?Q?uxyblj7Woy58779rBc2B43K6dk43rPaUpxUyaCyXuqDvIvLhuHNpCdMIog76?=
 =?us-ascii?Q?+e70rrigj6+7fx6m2oui9+YpebtX2rU4iM3r2pJP1H3TekhB5T0s0gmjpn/n?=
 =?us-ascii?Q?kr/DC6WmHrbANc2J73oZakq4uisM7Wh9D6yr36MSRNCcB9eFgSPvoOICNybk?=
 =?us-ascii?Q?2FPVk5Zv1iphsShABzlEG8ySQXKDec5Uey7wR4Wg4iYG36YxZGkOCVuCJNfr?=
 =?us-ascii?Q?IBizGj8vkyzC77clWwuau+EaKmPb9xKzZrZ7fNijKqENeu6AhduFJ3MKB46K?=
 =?us-ascii?Q?9zKfvkxGF4uDZlQkbSK9dhSNzzVpvZ7funTn95bx7RlGe+n9htOCO5V6lrbO?=
 =?us-ascii?Q?beeMm22WQpIr8ynFH0MXsWqjS3ZwKxem1qRvdRNKz6neQBU98Xh+PoeYZRIY?=
 =?us-ascii?Q?nfTcvb+pBbF5IIEQcJLqTXxWMBmYPzXc+VLek3XL272jv7E1h7SNL8RcVxSB?=
 =?us-ascii?Q?4w3qi9RmBUQKf5wOlC7qeUlfihVG8d7NBe8+ppmNuQE5F5EPfDfJ3qB0UkEi?=
 =?us-ascii?Q?um/h26CN6lxKDN9GWGS7VLdL5rbrvXSM8cgUnU4NwSBGPBy7cFqiRlCfoeRX?=
 =?us-ascii?Q?6oJIAQ4iZypgxCCUrAkqFWTVWxSDEEUrqyGOWyzrip4qQbSg2JkmVmlCPi8G?=
 =?us-ascii?Q?oqf2b39qzPK1R2cjWMLPsoQowA2qqY0lEyLpyRHC8nWksAYZL3oRt89DqR6x?=
 =?us-ascii?Q?hTeZBw5F3GOgCXfz1Yol6EmHDvOhi0n5i8xbLk4f2kE6Sb+2/CZS2Bsxij7c?=
 =?us-ascii?Q?zRea2C3bbGd/UJEjc35QpAoOguiQR2RcHHC6XXFP28isHIWSilEoxZVaW6oX?=
 =?us-ascii?Q?zes3GltQNN3EU7Ni101c/DDVjk47uKLovEsLi9WWGV/ZPUuhSRbbX29ZSRDu?=
 =?us-ascii?Q?XURw8IW1JapDePy3QkrQp0izv6UU7HF3Hqg9aiJ6xS2k3KhCFDgCzKOKgSyB?=
 =?us-ascii?Q?Kh2Y2pargYOu99AUNuMovuqJfPRCk5YJI8Pcqg4x0WIbcWY9spkmm7lVhRhT?=
 =?us-ascii?Q?vH4Lx47XcH7mJlMXiOi2Ji2DytWpdaMFvHI4djm+Gh2STOfRuimv4PJ9Vlrm?=
 =?us-ascii?Q?jPjhnbC+t35g9wmhBRvYtvCMkJ3cMqMA15iEGknX+OwHMB/map6U1jNlvFTE?=
 =?us-ascii?Q?Yywq4XOF0ZVPt2ktxhn9/EulcATOkSM419N0oHduAHbIqmG8m5qSpc2A72ok?=
 =?us-ascii?Q?sdS8essKaOJTbISjhwxUADnruSvScAtyZu8PE6tmEEU4vc+lBQHiP93xOh7c?=
 =?us-ascii?Q?BK6g8wgzq78SxjP3ozX9fbtNzkNLf3XuT6xNAf+X8+Wux8W/Juvb1a6nQz9p?=
 =?us-ascii?Q?Puhvr+5fTCBjxxOXZuyi1un3+/OOqJs=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ad0a9e3-a918-463b-4111-08df5d4e30b5
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 21:30:51.8672 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6himPtKICfq5ko/xdPSPWhCx9Vr7ynAZXzdI2ZYQ/w8H0CE9m6kCQzkDGbWhS2XrRvzakB9RWTYaknt/IdKTmdpH0zUvzFrsGF0iHpBAo2Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0838
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the combined pinctrl and GPIO driver of the StarFive JHB100 SoC,
with the pin tables of its twelve pin domains, and the IO-domain
driver, which sets the pad voltage selection of a pin domain to match
the voltage that the board supplies.

The pinctrl driver binds the IO-domain driver to the node of each pin
domain, so the IO-domain driver comes first.

This series depends on four series that are not merged yet:

  - "starfive: Prepare the JH7110 clock, reset and pinctrl drivers for
    JHB100"
  - "riscv: Add the StarFive JHB100 SoC"
  - "reset: starfive: Add the JHB100 reset driver"
  - "clk: starfive: Add the JHB100 clock drivers"

Joshua Yeong (4):
  misc: Add the StarFive JHB100 IO-domain driver
  pinctrl: starfive: Add the JHB100 pinctrl core and system domains
  pinctrl: starfive: Add the JHB100 BMC peripheral domains
  pinctrl: starfive: Add the JHB100 ADC and eMMC domains

 MAINTAINERS                                   |   2 +
 drivers/misc/Kconfig                          |  17 +
 drivers/misc/Makefile                         |   1 +
 drivers/misc/starfive-jhb100-io-domain.c      | 184 +++++
 drivers/pinctrl/starfive/Kconfig              |  13 +-
 drivers/pinctrl/starfive/Makefile             |  15 +
 .../starfive/pinctrl-starfive-jhb100-adc0.c   | 111 +++
 .../starfive/pinctrl-starfive-jhb100-adc1.c   | 111 +++
 .../pinctrl-starfive-jhb100-bmcperiph0.c      | 177 +++++
 .../pinctrl-starfive-jhb100-bmcperiph1.c      | 177 +++++
 .../pinctrl-starfive-jhb100-bmcperiph2-pok.c  | 114 +++
 .../pinctrl-starfive-jhb100-bmcperiph2.c      | 137 ++++
 .../pinctrl-starfive-jhb100-bmcperiph3.c      | 117 ++++
 .../starfive/pinctrl-starfive-jhb100-emmc.c   | 109 +++
 .../starfive/pinctrl-starfive-jhb100-sys0.c   | 100 +++
 .../starfive/pinctrl-starfive-jhb100-sys0h.c  | 108 +++
 .../starfive/pinctrl-starfive-jhb100-sys1.c   | 104 +++
 .../starfive/pinctrl-starfive-jhb100-sys2.c   | 184 +++++
 .../starfive/pinctrl-starfive-jhb100.c        | 650 ++++++++++++++++++
 .../starfive/pinctrl-starfive-jhb100.h        |  71 ++
 20 files changed, 2501 insertions(+), 1 deletion(-)
 create mode 100644 drivers/misc/starfive-jhb100-io-domain.c
 create mode 100644 drivers/pinctrl/starfive/pinctrl-starfive-jhb100-adc0.c
 create mode 100644 drivers/pinctrl/starfive/pinctrl-starfive-jhb100-adc1.c
 create mode 100644 drivers/pinctrl/starfive/pinctrl-starfive-jhb100-bmcperiph0.c
 create mode 100644 drivers/pinctrl/starfive/pinctrl-starfive-jhb100-bmcperiph1.c
 create mode 100644 drivers/pinctrl/starfive/pinctrl-starfive-jhb100-bmcperiph2-pok.c
 create mode 100644 drivers/pinctrl/starfive/pinctrl-starfive-jhb100-bmcperiph2.c
 create mode 100644 drivers/pinctrl/starfive/pinctrl-starfive-jhb100-bmcperiph3.c
 create mode 100644 drivers/pinctrl/starfive/pinctrl-starfive-jhb100-emmc.c
 create mode 100644 drivers/pinctrl/starfive/pinctrl-starfive-jhb100-sys0.c
 create mode 100644 drivers/pinctrl/starfive/pinctrl-starfive-jhb100-sys0h.c
 create mode 100644 drivers/pinctrl/starfive/pinctrl-starfive-jhb100-sys1.c
 create mode 100644 drivers/pinctrl/starfive/pinctrl-starfive-jhb100-sys2.c
 create mode 100644 drivers/pinctrl/starfive/pinctrl-starfive-jhb100.c
 create mode 100644 drivers/pinctrl/starfive/pinctrl-starfive-jhb100.h

--
2.43.0
