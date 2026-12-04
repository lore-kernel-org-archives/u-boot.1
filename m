Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 333EF606A335
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 18:15:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FLB4YQX3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qtGLIdjP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1283B40E1B;
	Fri,  4 Dec 2026 18:15:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0OnnMxtYhu4F; Fri,  4 Dec 2026 18:15:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 50A9C40E1E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796408118;
	b=qKiWPuIufP/RfRLxI01gyQQbIf/d4ncT0b8DwpLIGpcP2KCd6pQvrjlQeg+FMTAAY87H
	 v7LXH/1VkTbil9Enr1ouoZqBIqJwPAra4CubppP4vxDCW7hUXvaLsGnaSZI21MW0aERC4
	 Lw2Rnj9ZdlGrTE5KF8GpKnImjTbIuoq3f+YuIZG3+YoPByEYHo2VH16GHrv+YOqY9SEQ/
	 lTQ4tdDtu9j3iwIGkOYvuSCECuyJYnYp3WOrRXQIILmkrpaip3MDDrGJdSs0+9vtDXZ/K
	 UHVeTJ+a4I9ouPYKMDtTdpTiGLwCK4ToSIT+MR9WsIkW8HKpBqDDCrj/XS2QM2S77YQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796408118;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=fBIetpiv7Y/usKvAZPvaXlLzy1+4tW8Mk19TOWAGT4g=;
	b=kwniIaWKOMcEJCbWS2tSMkQoACFQ/RPKTEXeg9uCnMOtWQjzjzfhT0+tMWhYW2URhUK0
	 QnutoKcHfNj9xb03jAohWMKDQPWJzErZ/cOGJbLqGdxpkYEUJg1BOI+z7jeimXsa1FdCm
	 iYyybQSUPewwZ9RNVf9b5YUfrfNaj4jOzKnBQ4KgMdDvids5AKMF6DsbOBLtGuw4dbqLL
	 7WCCZDN//7vQE1vrbSjd56H5/+nvdWkaYPE9x54VZIbTesdpjZZ2vjOAvNjCUDXab5YEh
	 51ICctPYU3nNXTqXi8T4RCN1Ra4rbJl3GRX1J6sB8SwCWqULDKyq5Sy10zY7J62JStw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qtGLIdjP;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796408118;
	bh=fBIetpiv7Y/usKvAZPvaXlLzy1+4tW8Mk19TOWAGT4g=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=FLB4YQX3kqSwk6zX+cn9KpOwkarqGTKmxA2mrUGmW16FBW0TLrPMLWqmfz9F7HdHP
	 gV3OYWOcn+hsY4p66VBpd5vAuNSmx3EDNdsgqONCG0YGYv2bKnm9o/K7ZRMepy89nr
	 bC3zHPPhVBpL/+9pCiYmXoQTWq2Dosl5/2e45tmn94Z1ms7kD2Zvx+N2AwIu8Cq/o5
	 6jPtxJPJ2n86oHqVsPLkP4hIHeuuaCUUHMnwJIsLIhVtHnH75kHk+ArXVDJXTQtjAM
	 SPc0ZwLuIkhydZTsAtO7vnUVDCfFGjCbtguCCXSwgQHzv/psn9QIt/odcE5wPzf5uz
	 SMccxDwfIXaWw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 50A9C40E1E;
	Fri,  4 Dec 2026 18:15:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 64537120
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:03:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5649440EB5
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:03:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KJhz4pPfuQhM for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 17:03:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C5BE840EA9
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=effeffe99@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=qtGLIdjP
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C5BE840EA9
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:03:30 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4a207b02a2cso9461565e9.1
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 09:03:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796403808; x=1797008608;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=fBIetpiv7Y/usKvAZPvaXlLzy1+4tW8Mk19TOWAGT4g=;
 b=qtGLIdjPKIJxhjQXeN2QJl37piX3yj9YN+JIyuKmS1wEVT+T8DrkZ/2GnQ/uyEXyhI
 khr+r7ysVMAZMLiZhio66jW1vDy4yBI929HpP2ZlM4AFazM0hzb8L9DySrB9CdwwSSpD
 lX3MkEnb5oHKibuclj1DGlrgqY6O/5U7AFkpSk0a+AWqtCV/Ui36B8F2DZ37EzgW7a3y
 TKPQIDUvily2js06flhdQQM3pFhFVCyHDtH3KPPnpM8sgB/6YTYllTVlcAnZM1z8JPX5
 RDvtShbK+WnoZ3iFgucyOBpM5xj3zlJZUQ/jYUrNV5XN56IUVP8g/nglJ2YyONUNLgTS
 H8HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796403808; x=1797008608;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=fBIetpiv7Y/usKvAZPvaXlLzy1+4tW8Mk19TOWAGT4g=;
 b=KIw1VSP9z7++YjK1vlqO8Y0ZQRzjujM7jL4LZ8+3ZwN4+9P/ch7FasBQZJ/je1ENsY
 Hv5lgHLEWZBe2KNZHmjarPLvIYvu1oCA+rEPJVtokmMf+Z/VOjFuoO//OlMQeCATc+aM
 hQssy8iDHhOVLzVKfeXdTNOLCrJOIB1nbdIwXUvMH58E5uy2zs6tpe4YZNFiRSuhJC3H
 5MYbu/HMAU7DIARctUrRBpbK8bfutyxGGnAOR0i1z18Kash6E4jNi4Er5+57cr9p+IiS
 EmHZ8QVhepVqs8Yzhd8DgSeEON01o0IJVuYpU10eKZ7YE8nsucdG8LV+MZp0eYwPP12t
 cJAw==
X-Forwarded-Encrypted: i=1;
 AL+hErEMO4ifK1E8GaXfTcGiRUlE3TH8PLW24Rq2FU8IKslOR5HLS/mXwBlDHGdaTn+qztz3pIPFFYY=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z95lZpdHazCfICd0LlKarPttxC1qWwwTtLIPtKK4zxzcIBQORJd
 gR5kEorLSwaQdjHrQ3bE3scBRq2fHN2otSYeedMHrQ805PNZVYQ4SL8n
X-Gm-Gg: AZFdTZeFxiru1NWO9u9y9avLjCy/IniSDb/OTvsn+7PBwKNWdP6QejEJvzDnbHbeW/I
 8T8ryHON1Cnu3JANEJEpaFiQmftfG+vePQly/wPT2usDje3MRGe+oVryZAE3gTfXdaimDlgnzMJ
 HgflInBb/QOuG23hHATUXz1tmGmtq/ZkWhxgkV4stK0Ejl4nMzEl1ix4UaanSS0ekSwmh8CXSfq
 EMnAqksCQoYVbrAocWlWXkgaiT7A38HMSkc0cgh8cYY2O/owUWmHz5ipMHFH9vbpYWj8tdWdJuj
 swT/efwX3EJT4ySS8wBzllMoslT+2yQrbBCBR+yOx/MJ8hR/LyTJub9Azo/CKm7I7XW0zCjaQy6
 HD5lhJ0BEDzWuRSKV9zPWKGRo0DQ4DiCUiGTi5H5SI4ejo1G0Fx3jRPGyxM72bV9cT1X07Ig2v2
 jzDIFDcEhFLNryltZtnjjCs59g71DLOlENuo+uD/ajd7CqPHO5HDi9tXB/roJtmDb7N5Cluisl0
 51kYs3rrXymnFa9uYNkTmI7zc3atsMdgUhHKmLVWi+g4Kdi6pagSQTImixYeprnAf2WsYJ6FqSV
 bOXwEbRaGxsB2xxVVhVuO5+2xy1mst9Ws+S2tNrGcjCa/ToHPPC++0kTEFR76F5S1GHf2kvABvW
 vtM+6q/iXo502
X-Received: by 2002:a05:600c:3ac5:b0:4bb:647d:dabe with SMTP id
 5b1f17b1804b1-4bbeb6fc0e2mr50006545e9.3.1796403808275; 
 Fri, 04 Dec 2026 09:03:28 -0800 (PST)
Received: from [127.0.0.1]
 (smal-20-b2-v4wan-173097-cust1152.vm20.cable.virginm.net. [77.97.36.129])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea09a089sm124705105e9.1.2026.12.04.09.03.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 09:03:27 -0800 (PST)
From: Filippo Falezza <effeffe99@gmail.com>
Subject: [PATCH 0/5] mtd: rawnand: sunxi: Fixes found on MLC NAND
Date: Fri, 04 Dec 2026 17:03:21 +0000
Message-Id: <20261204-sunxi-nand-fixes-v1-0-b84f63a15fb2@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQqDMBCE4VeRPXfBhGDavkrpQc1ot4dtyaoI4
 rs31ePH8M9GhiwwulcbZSxi8tECd6mof7U6giUVk69943wd2GZdhbXVxIOsMEaIt5jCNTqASvb
 NOIZSPZ6nbe7e6Kf/D+37D/a2p250AAAA
X-Change-ID: 20261204-sunxi-nand-fixes-e4797d4871ee
To: Richard Genoud <richard.genoud@bootlin.com>, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 u-boot@lists.u-boot-project.org, Hans de Goede <hdegoede@redhat.com>, 
 Boris Brezillon <bbrezillon@kernel.org>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Tom Rini <trini@konsulko.com>, Filippo Falezza <effeffe99@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796403805; l=2161;
 i=effeffe99@gmail.com; s=20261022; h=from:subject:message-id;
 bh=n+vcRUZOTpXV9bQRxwCu/VaqXVAsoBoxKNjYkxyNjx4=;
 b=Y65SzqoPggL504i6s2pVknXpZyo+OL8da2/dyRqwnRTu8sfJ1534MR2+DusZZc0RJn1+w6aZo
 kTGw2DBKmluCFBkiBrtDKCmodu1lL+l3ubzrGuXU/ctToyL3/pqSBGy
X-Developer-Key: i=effeffe99@gmail.com; a=ed25519;
 pk=7PPwl4QILojrh+ATB5QOpvXVmmoxaxyLQhrLRLWEL0I=
X-Mailman-Approved-At: Fri, 04 Dec 2026 18:15:16 +0000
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello there,

these are five fixes for the sunxi NAND drivers that I ran into while
bringing up the MLC NAND of the NextThing Co. CHIP (Allwinner R8, a
Hynix H27UCG8T2ETR-BC with 16 KiB pages):

- the driver read the ECC status after the OOB transfer had reset it,
  so an erased page with a few bitflips came back as garbage instead
  of being recognized, and uncorrectable chunks were reported as good;
- EDO was chosen from the timing mode instead of the clock the
  controller really runs at;
- the ECC layout arrays could overflow silently;
- the syndrome ECC init used an uninitialized loop bound;
- the SPL could no longer pick an ECC strength above 16 bits on 16 KiB
  pages, so it couldn't load a U-Boot written with 56-bit ECC.

None of them is CHIP-specific, and each stands on its own. The CHIP's
NAND support itself follows in a separate series, which depends on
these.

How these were made: I developed them with an LLM coding assistant
(Claude). It wrote most of the code and the commit messages, and ran
the builds and the tests on my CHIP, over its serial console and FEL,
under my direction. I decided what to change, reviewed the patches
and the results, and I'm responsible for them, hence my
Signed-off-by. U-Boot has no rule on this yet, so I followed Linux's
Documentation/process/generated-content.rst and say it here rather
than in an Assisted-by: trailer, which U-Boot's checkpatch doesn't
know.

Signed-off-by: Filippo Falezza <effeffe99@gmail.com>
---
Filippo Falezza (5):
      mtd: rawnand: sunxi: Read ECC status before OOB
      mtd: rawnand: sunxi: Base EDO on the real clock
      mtd: rawnand: sunxi: Set nsectors before use
      mtd: rawnand: sunxi: Check ECC layout bounds
      mtd: rawnand: sunxi_spl: Fix max ECC strength

 drivers/mtd/nand/raw/sunxi_nand.c     | 84 +++++++++++++++++++++++++++--------
 drivers/mtd/nand/raw/sunxi_nand_spl.c | 11 +++--
 2 files changed, 73 insertions(+), 22 deletions(-)
---
base-commit: 592f30997f6cd294ca04a9e6f0066f075659c0a1
change-id: 20261204-sunxi-nand-fixes-e4797d4871ee

Best regards,
--  
Filippo Falezza <effeffe99@gmail.com>

