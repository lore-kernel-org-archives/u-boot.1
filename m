Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6F44606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 16:29:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Tyz4M5sW;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=RrGdbymV
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9D55560A97;
	Fri, 18 Dec 2026 16:29:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lGeCF3xdAZjb; Fri, 18 Dec 2026 16:29:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4179F606F1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797611363;
	b=ci8UwtUMm/5gL9UtjuVMUvOsChux97V+5P5/OWWha8J79AzDkLH0YwAhSTg/fPnlgQGR
	 mHqwUQ5Yrcb285XZMyT9K0xbtyfyuYnJvnEhP2//jYbPc098fCSN0OYOlwh0tFrUQ1EYg
	 Gn6hNPJUehNPnkAJyIIMzvK0zZOBsPiCtxlVhAzggOqNYTnrXQVObuGKCzlKcxTn6dacY
	 1s/J+sv6wXf/VYhqGaEIkaerh0majCtV7Dldyx26a349AjVlhrLW9DN2OuyiUQxeozYpP
	 2Jk6pUOu1ahqM4NNq8EIvZrYDhiU7hF1wvWWH/DijDcNty8DA7Q9iRfGgpDUChOd5hA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797611363;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-Amp-Result:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=rd4T5BbtUdpjKMMyKJWuG1Hc3KFUBowtN757wOwMLBw=;
	b=pdJJx3qQaujiOueMNyJ0dQVxzO+GM7oAd9T/eFj/4Oi1Gd3yZqH3ZVPgPWCLVNfM7isu
	 TeKN2hLrn724k7CavIkepmxUImK4DhGWOqV2XTNbBPAusFBV5g8EoRWsRoO3X0zazr9Yr
	 llbtjo77dKdaCiWxn3JocmlJlyjGIKSdb7I+QDxduznGQbKcDz/NO/7eLdKDda6FtIxvP
	 8+kGh12UEtnV669e+Os6AHxfv4hYh9dz/ZqnW6LAwyN1NjRalU8IiCnfeWCD5VNZUt6wW
	 DjeCy7xo9K0J3sOp6gs8A/wPl2o6S0Ntt0Iuje76sNcI/MAgLIf+oDkcYlzj4zZd8pA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797611363;
	bh=rd4T5BbtUdpjKMMyKJWuG1Hc3KFUBowtN757wOwMLBw=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Tyz4M5sW9/hKfAZtWEnp22XYLl8+XtKe3mjn0/uvDJrvxt9fw5m8jmflH7Uee+uY0
	 le8d76wksvUl9iCq9fKokruVTdL0kBwzug/AAN+1Z4VD5IH/5QKkCHGXoT2RxQpP5Q
	 BdrvkH8ZKvFpDcxoJPHDEDFUedV0MKdI+X9T25aNyZhPl4wEG50EK+oKOgrn3hLJrV
	 I+SEzXlxTzpkQDOWFtTW7R0AwRKK+VxXWjk/pkqMz7r6W7ctzVOujWHRJflqqlsKOa
	 wx6cQrTE6cLNaeJZiNPQ2N3F3KYbFH/d5RoX1ExJMnzllS1mU3GkCGf1OPrzqZLCbs
	 JSkCxT/FdUyfA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4179F606F1;
	Fri, 18 Dec 2026 16:29:23 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id AEF2F169
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:44:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A114240BFC
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:44:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 34_qCxlVCmks for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 15:44:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4C2D440BC9
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=68.232.154.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=68.232.154.123;
 helo=esa.microchip.iphmx.com;
 envelope-from=prvs=80542ee0a=jamie.gibbons@microchip.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=microchip.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=microchip.com header.i=@microchip.com
 header.a=rsa-sha256 header.s=mchp header.b=RrGdbymV
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com
 [68.232.154.123])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4C2D440BC9
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:44:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
 t=1797608707; x=1829144707;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=v2d6c2VX93YPQfxrIVfOaoTE19EZ4UvGE6mS4k2kmLA=;
 b=RrGdbymVKoxf8EHbKn+/FrqRFrfVtlSP08OCqzsb3JSsCwJq4DU/QIQh
 18MFF1N5PIoe/eZ17H50wCAP1ajIaF9TjPv5z5Z+7k9FdPH8INRny7Xfd
 OdzRDLZmNLPBE6eZ2mgcvyT4e94YHfynmdOWoL1uxwYla90sRv9VeJq+4
 h5U8yDTZKaFEM0aDp4wffTjzMmsXcxjAIUTccs2bRl6IPlcQ3gqbinfD7
 mY2VDd4UP+k7IHb8s8evyVmSQiaAd7O7TBAHodCb+TpBLhVMwk0JPMq4k
 NjJO4W0bNIls/UWRLO059oRmdRYMVOG0iXo96C+vzXzbyBuN8SeltKsz1 A==;
X-CSE-ConnectionGUID: o7uDabiQSVCMcSQAfb0ztQ==
X-CSE-MsgGUID: pnY3NhB5TE2K8mhc1dnCZw==
X-IronPort-AV: E=Sophos;i="6.29,107,1794898800"; d="scan'208";a="67098554"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
 by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 08:45:04 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.87.71) by
 chn-vm-ex4.mchp-main.com (10.10.87.33) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Fri, 18 Dec 2026 08:44:55 -0700
Received: from jamie-dev.microchip.com (10.10.85.11) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Fri, 18 Dec 2026 08:44:53 -0700
From: Jamie Gibbons <jamie.gibbons@microchip.com>
To: <u-boot@lists.u-boot-project.org>
CC: Conor Dooley <conor.dooley@microchip.com>, Valentina Fernandez Alanis
 <valentina.fernandezalanis@microchip.com>, Tom Rini <trini@konsulko.com>,
 "Bin Meng" <bin.meng@processmission.com>, Nathan Whitehorn
 <nwhitehorn@pa.msu.edu>, <jamie.gibbons@microchip.com>
Subject: [PATCH 0/3] riscv: microchip: add support for the PolarFire SoC
 Discovery Kit
Date: Fri, 18 Dec 2026 15:52:16 +0000
Message-ID: <20261218155220.1990086-1-jamie.gibbons@microchip.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-Mailman-Approved-At: Fri, 18 Dec 2026 16:29:21 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

This series adds support for Microchip's PolarFire SoC Discovery Kit to
the generic MPFS board.

The MPFS Discovery Kit devicetree is already provided by the upstream
devicetree sources, so no new dts is needed. The board is supported by
the existing microchip_mpfs_generic defconfig, which builds a
multi-DTB FIT and selects the devicetree matching the compatible
provided by the HSS.

Thanks,
Jamie.

Jamie Gibbons (3):
  board: microchip: mpfs_generic: skip dtbo processing on Discovery Kit
  configs: microchip_mpfs_generic: add MPFS Discovery Kit devicetree
  doc: microchip: add documenation for MPFS Discovery kit

 board/microchip/mpfs_generic/mpfs_generic.c |   4 +-
 configs/microchip_mpfs_generic_defconfig    |   2 +-
 doc/board/microchip/index.rst               |   3 +-
 doc/board/microchip/mpfs_disco.rst          | 105 ++++++++++++++++++++
 4 files changed, 111 insertions(+), 3 deletions(-)
 create mode 100644 doc/board/microchip/mpfs_disco.rst

-- 
2.43.0

