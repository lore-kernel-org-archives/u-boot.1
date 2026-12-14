Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81E9A606A327
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 16:35:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kWzFNTc0;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=PA+UsaEX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C55F060A5C;
	Mon, 14 Dec 2026 16:35:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WXKkdltkwuQs; Mon, 14 Dec 2026 16:35:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A4F8360A45
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797266130;
	b=svEz/IBuQz0lAWUA6waHqwJ3o8p11hif0FPyB1ISoEoCRoAxjMJb8fgUUh1PVOqbgh86
	 +PPUEz7sPMy7yH/G1Z6/sHtEQhaq1hj+L2/aFU5mcvSx1ZTaC56Tn/0YMwpsHYYAoxy/h
	 0giAK2ZN3br/4nxjHJCPw9e2WQtmJBB/eCe8NC4T8fzGhWnaZqjdGoNkIoCUPjEo9rxGB
	 tEsztQuh+mMmW69JEV9p45gZA30DNoWW9u6SjnIR03mMrzrO79fmGuC7X7MU9hyzhqpGp
	 FtZggBCWYK0igJlAbFtmgH7ZIetPcX6UnSuQGXFSJyQDCZNuvc9/ysYJb3hSUDKwpyA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797266130;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=zFs6d0x9Nk20bOI2Cw6tsb9juZVp78/WG8xhMfEsIq8=;
	b=PgnCNxX+PxjQTnzB9MNcwrQ/AjDRfnQkAs7NL6+o5L0HqOU8gOEWCZn/wkyCeRvd0VRp
	 j00plek+iaHJkNoCVrAEz/TLdUO4JZhKJjMAMPR6cKdweUferHyJuTGriN5VCHUlEeWeA
	 yF+ntfHxatA3MnACl+oZqGCvdpBqBwr4T0g3pm8ztiYPT+Xo4chmBbsMoEnypODPQbWC2
	 aX8VISlcYg4J5TX/KhhrGNifXcHj1rAJ449CJ1kAZvNw8U98oG+gnwIAyiqb+diZhLOj7
	 0xyf9Ri3j6+EBxlvOD/Bb4Fri0y6dMebGMac/SWgoP0fzdutmzFM+9pPD8JC2nQv/gQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797266130;
	bh=zFs6d0x9Nk20bOI2Cw6tsb9juZVp78/WG8xhMfEsIq8=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=kWzFNTc0QcqT/BHg8icpHkBuemNAqUpp5fub3rp6k3OU+CpyzgeDgldI/Q3bCMnW8
	 s3+FemAOicRDEbFcO5AnXPZL59WGfm2MYYvrWkbO4+TaZ124PunJmmS/KIAyCCHf2d
	 tF7gD47NlyWA8DcqucBN1sw1264hqz4cWqcvuUNTTcMCSQOJaEDUGWxY6wa23It064
	 60Sn1vSJWHszKgaaveMSl/IZGycJRaon9iaxx5VSKeWJHQdfmwa+81HpZo+L3/oZVC
	 J6JmJjKgao3IM1gGht3SN8EvcBnJ5qz9wbCoEG8EZvlPG19/m4Fo93xlW5t0eNJLxy
	 LCSSvLVrE8VUg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A4F8360A45;
	Mon, 14 Dec 2026 16:35:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4ED9B1BF
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:35:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 40227400AF
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:35:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ON2-nCVoDWwX for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 16:35:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5AEAA4008C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a01:4f8:201:9162::2"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:4f8:201:9162::2;
 helo=bali.collaboradmins.com; envelope-from=arnaud.ferraris@collabora.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=collabora.com header.i=@collabora.com
 header.a=rsa-sha256 header.s=mail header.b=PA+UsaEX
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [IPv6:2a01:4f8:201:9162::2])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5AEAA4008C
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:35:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797266122;
 bh=H5OkYOQrH3CpRhIovwxUV/X1M7HacMc9ZhFb5oZoxk0=;
 h=From:Subject:Date:To:Cc:From;
 b=PA+UsaEXBOhlSX0hSZ0jV6hEjVUEHi49gUGph+baBemIRY7nGlDfxnJYamD8cz2Ee
 03pbUbR8WTzOP9QEWj0I9JBQ9MN/rxHS2GY8yB5aQKVZKN2z3qMO4OikVza4oiVtdZ
 WXHaAZcSN9uCUmkU9CJ4XV/rfrT1EvT68rNSekGTiHwRKQqRQ8B3CBhJT0Nb0u5HuN
 NwpaqBadecxuxxgWfhyhimjV96kluD7NOcYkViPvsk/wF1qbJ92558HI5Q4xWL/UPT
 CtOgCwoWjdgnQTBqIK02tgabUyEUQ32szLz4i0cUJRTilbrSuMGO0em0hJF5Gpjd+8
 9gMBpc+l6mJ2Q==
Received: from johnny.home (unknown [100.64.1.83])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: aferraris)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 0AA5C17E013F;
 Mon, 14 Dec 2026 17:35:22 +0100 (CET)
From: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Subject: [PATCH 0/2] clk: mediatek: add support for the MT8196 SoC
Date: Mon, 14 Dec 2026 17:35:07 +0100
Message-Id: <20261214-mt8196-clk-v1-0-19feddab4129@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MT3dwSC0NLM93knGxdQ3PTVGMDg1RjwyQzJaCGgqLUtMwKsGHRsRB
 +cWlSVmpyCcgEpdpaABMRPS5uAAAA
X-Change-ID: 20261214-mt8196-clk-175e300e31b6
To: GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, 
 Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 David Lechner <dlechner@baylibre.com>, 
 Julien Stephan <jstephan@baylibre.com>, Tom Rini <trini@konsulko.com>, 
 Macpaul Lin <macpaul.lin@mediatek.com>, 
 "irving.ch.lin" <irving-ch.lin@mediatek.com>, 
 Arnaud Ferraris <arnaud.ferraris@collabora.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1345;
 i=arnaud.ferraris@collabora.com; h=from:subject:message-id;
 bh=H5OkYOQrH3CpRhIovwxUV/X1M7HacMc9ZhFb5oZoxk0=;
 b=owEBbQKS/ZANAwAIAdPrtZZruZGWAcsmYgBrIBrIpEKo5+LvWVJn96swb0XhRwy0Zwu4UVUnZ
 aYBBnbvC0qJAjMEAAEIAB0WIQR5bbOT3D/0AiK26iLT67WWa7mRlgUCayAayAAKCRDT67WWa7mR
 liIGEACA6cfmETQBX1Y8HzGJp2NcRlSx491Nj00sFz6muq4P4gSYLJEBTtHSGLhJuz2aB1tejNv
 8VGjDqRycjPcv9eZyYKguHAYnanSMdwd2nTLZMjd+wc+zEWgtEgzDNvTClJHPQA4az8ufLLBNlR
 lPJriHuQSUNrh5q78StIF2a7sZ1F6KOzUWaaIYlBDFnutb1JuGZ0feBc0lLdJQQr6cAg0dKZ/4x
 JbTrdHFDLgG6HFaWteHGznigDT8OQRo10I3zLS3A8yxAa4ERPKXcI+Ia1MgZqScWYsHnSuN/H7H
 n0tBaADo9VSBDkPBEQZeq6ef8o0HW3TKfrSy0d5xqypR3LBESx+qR8Cs3TVNkLTQM10KeIK+NZd
 f3R1A/W/FbQAYNv+RmNUi4HaC4LM7S1ch4KBJHBQPsHp4itWuXk1GtcY2nYRRdbddBf6FJ1ueFB
 SYbDqjBfFPXhTkE9bkuQNmNmA+Rg8ZhY/4gS4Ij87m3CH4oqjp+c3rFKqR7RA9tLuNu8c5AqRxr
 2+JEBSEzmpSWTLodomXRz/u+FGgCJbFX2s5XHUS/17Zg8iEJ3bblFQsaObgL6Lx5RLTmVBJBqNo
 6PcXAXFlDis8aCbgtpVHHBiVxHCWt3IPO/E8FPxgaKqW1J5+yp8aCyYXNWw1paHZmOCG4Ss74ZC
 Irjmm0zPHl8yTAQ==
X-Developer-Key: i=arnaud.ferraris@collabora.com; a=openpgp;
 fpr=796DB393DC3FF40222B6EA22D3EBB5966BB99196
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds a clock driver for the MediaTek MT8196 SoC,
implementing only a subset of the available clocks in order to avoid
unneeded complexity: while this SoC has 2 APMIXEDSYS & TOPCKGEN blocks,
the second ones are dedicated to managing clocks for the display and
multimedia (camera, vcodecs...) subsystems.

Similarly, multiple clock blocks are dedicated to subsystems for which
there isn't any driver in U-Boot (e.g. PCI Express) for this SoC family
and were therefore ignored as well.

Finally, a few clocks are effectively managed by a hardware voter IP:
for the same reasons (most notably the lack of expected users in
U-boot), this feature is left unimplemented as well.

Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
---
Arnaud Ferraris (2):
      clk: mediatek: add support for set/clear PLL enable registers
      clk: mediatek: add support for the MT8196 SoC

 drivers/clk/mediatek/Makefile     |    1 +
 drivers/clk/mediatek/clk-mt8196.c | 1875 +++++++++++++++++++++++++++++++++++++
 drivers/clk/mediatek/clk-mtk.c    |   14 +
 drivers/clk/mediatek/clk-mtk.h    |    4 +
 4 files changed, 1894 insertions(+)
---
base-commit: 496cb67596cf83a0c75a9ccf138c6fb4069c730f
change-id: 20261214-mt8196-clk-175e300e31b6

Best regards,
--  
Arnaud Ferraris <arnaud.ferraris@collabora.com>

