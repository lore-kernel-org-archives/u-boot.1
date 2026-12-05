Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16C30606A322
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 15:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=X+0+t4om;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tD53tpH/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DACB0606BA;
	Sat,  5 Dec 2026 15:58:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UpjcbEBj6Kyc; Sat,  5 Dec 2026 15:58:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B92C76065C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796486315;
	b=dsVllXCaIuf8THyiPDfQ4nNiTB2+QxxSG+Ih3lCz+8O92gdYxY493yldjBUr5Strh95O
	 sfnusE64D2Gm1eueE56duT+azXpARv1c1B53R2qlO+8ZCuP7sGTPdPiLsqIZ9LH3wEPA0
	 aOop0/gX7Lq46FXh+Uoq72xuzpzqNyAobJA2QJywmXv6VuEbOGYokfZntDomBiU4Dk8cv
	 j3QNv4ypv7lim4L8aaqHk3NY5MlZmtfFxBre5+v22YoWxzq1qf0IzhfGqFuDt/oAQFFNj
	 zW2OvX4ICrQwJtAKodwYQIltVjFfp6NqowQmUq33ZyYNweN0gb0tGUEWye7YBOsNjiw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796486315;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=XxRtcSC7KrZHDajVuQf4hVSc7jU34hC4Yu1tkDz6AZQ=;
	b=sy/cf3sriJgm/Ik0Ms9XpiVD0ixLdzPIZwzcINVt+oF+BAN5s2D0usj/KQnhC2qwGD8O
	 iOEhwdlxtcV3+7mDDuk4Cpoe4Ix9WLuaKhP/Ehfn8JXfs7tkztjKN6KZbNS0PqrzxDm8q
	 0MGy1iLJ/dZOlSxxQz92+V63SCUVv6Q6lxPbUL7sfLr4VdFYWND+gl6K9b/bcs6Qpw28z
	 nFJMT2yyYknqUM1K+Pz2TsVulofHKc5mSfRHoOtntUD0/sDzCJY6/7JvfbbRn4SxvtNG/
	 CREAx1MKsKA/q1yINajIbg3jrjSbNTFMrc6gdVo61nKoPE8AWwb2xgY+bwAo1tq2H3A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796486315;
	bh=XxRtcSC7KrZHDajVuQf4hVSc7jU34hC4Yu1tkDz6AZQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=X+0+t4omS5zZKyxywmE4BlhuMh0Oio4RJtuVMlFzJo3chvCPmOLjEAh7pOgDFja70
	 tpelPYS9xV4qsAbhXiGtOD9KX610x1RniedAIKA6NfVCyHlPNYN1Fhivkch1fUrk9a
	 jiAWeovQBaGp1bkGXO4cPz/lIUIkjCpzhRaPUGKOM9gxB4yrgwzWpNZx5NycYKc+Vn
	 QC/3/jYqYpZTZoukB2eJrcxrCZOOG9AzdbUvM11thULbrx8fohde+sLIjUk1dEtsUy
	 Rgc01a+LLus1CHC1KoeckI85ldR/GoSv0DV9JpnE2aUijYJvymqi/OzbXCK1Uhc1go
	 bKLMGCF14N+9w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B92C76065C;
	Sat,  5 Dec 2026 15:58:35 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 397DE158
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:15:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1FC3981EE7
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:15:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CG4B93uGgkBF for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 10:15:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E3CA481EE1
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com;
 envelope-from=effeffe99@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=tD53tpH/
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com
 [IPv6:2a00:1450:4864:20::42d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E3CA481EE1
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:15:09 +0000 (UTC)
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4a7b8abe209so1141335f8f.0
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 02:15:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796465707; x=1797070507;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XxRtcSC7KrZHDajVuQf4hVSc7jU34hC4Yu1tkDz6AZQ=;
 b=tD53tpH/K7ZGUgtYzeJfLtvuD4dwE0UAxgavMPkkXPD2i1FdyFHGsvTtM6j0S0i1Vi
 fguR97xLQ1QGE7dXBJ3VXNdWjtZZSuXvjljdJsgwQAylveSqK4TOjRfSWGdSYC9EqsTK
 YUbkipkg6u0wHxSVXoFEG497swaLgZyMSH5jnoTCsf5I4KiFWWjfIaY6ci2KX1T8P9ma
 NaJDIZj1GmYSPPsBtwS8cG+Ax36drw7JUoVwJ/QoTKUwBpYUnnMFzl8rx2qCqB8Fb3qy
 V+Zi90ZROVdzWLDmPheik7iSy9fNbb6R7gOJMN7BC3gwMdTSvAVbJEDvGaPCVBRWwNyx
 JU3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796465707; x=1797070507;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XxRtcSC7KrZHDajVuQf4hVSc7jU34hC4Yu1tkDz6AZQ=;
 b=fkeHb1qmrbbfLP07L/sZ8WtgfACePhjNS/qJalw2f0FoSBWT9FupRUslLjBeCqFpLX
 QS9FpQFCChNEVdvGMVRZptmBVCGrXyJgcDNrFaMagpetnvo8EWCahyGk8jZjHkLBkU4K
 5DFaHNzyZ0qY/cVfdi3J1xSdtXI5rJQx9JlpLDOSB5fXL1eHox1VPTYkHJMFRmQmur0o
 eu7T5/nO5QiSr1A4wwMZg4tOZZ9UAqEbEZg4DKt1U2DFVBf3raPNlCzEPM0xGXTw4yGR
 LqLDq+kYxstB6o2X1/G0vDsLd27pfy6WupIVxgyHmpJZJJk05SzL+LlHLyo0ZdfvWpW7
 zp8g==
X-Gm-Message-State: AB4q+uFhcUG7yXrnCWh+9rKg1gMYkxXDOc0/1KJJkkJhZ1sbhNcsmUlL
 cQHHVwzT7zfKCC+o6071wsRKMptrPsWJJ6IN2THSdlu1eZrIfCZ07I96
X-Gm-Gg: AZFdTZefBUMPXID3Q41dsY6+hvI4qNEBpfnQJwYqHftSMd2TdTyLdE2S1JBwAH3lwVy
 ZPsZydCPI/45sgXDRnBSHlU8Iqu7pwKCAgo4fF7s/GHG4e+MliFmWi+57PNGnm4ch3hdS1QK5ad
 9vzw7jk8kkcnuhYRcKK8HLmc1JOB2W5q2PbOlYlXz9MuKw5QEhCOoQ0hu5gNRBp4xQvj9Rsvr/M
 YBlbT9/hEOsRh1hclu5zxx+q/l1bAl7nk/Na0u+Hbr3xc1QS6GjK+Rl6qRY+QfSz840A+0P9icf
 fkksgsIO9tm+swkdaPAC1IU4kH8d12LtTTDoYnIlP7V0aA44UBbMMwTw2eVINfctEKsrz0MrjCC
 pVoRzag5vprheglKSFOexyZcDv009KTe1osq0xrZkH1r1T2Uuz/jEf+hbu65KGGUT/D+oXujpKu
 C291l/1kFgCPmDR746q8daGcMjreTBTcklAsPg9WEsQpooTEvekfXEWPyS1F5GSVLp/ac5nU0Yc
 OvOQvNU4g+SDlP4a36UI5a0evEdtiVgKzkPcIhyFSsZsJ4fYqcKRyHY4c/BWf0FigvmkSsoJZp6
 PZZLjCjWBSpWCCaiIwI6w+48MbkxAm0nG+24MA==
X-Received: by 2002:a05:6000:4804:b0:4a9:cbb5:803f with SMTP id
 ffacd0b85a97d-4d1e9d09d09mr7452756f8f.37.1796465707412; 
 Sat, 05 Dec 2026 02:15:07 -0800 (PST)
Received: from [127.0.0.1] ([2001:470:18d9::108])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174452809sm10865023f8f.53.2026.12.05.02.15.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 02:15:07 -0800 (PST)
From: Filippo Falezza <effeffe99@gmail.com>
Date: Sat, 05 Dec 2026 10:14:37 +0000
Subject: [PATCH 02/11] mtd: Add page pairing scheme support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-chip-nand-v1-2-6d7d588365af@gmail.com>
References: <20261205-chip-nand-v1-0-6d7d588365af@gmail.com>
In-Reply-To: <20261205-chip-nand-v1-0-6d7d588365af@gmail.com>
To: u-boot@lists.u-boot-project.org, 
 Guillaume La Roque <glaroque@baylibre.com>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 Tom Rini <trini@konsulko.com>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, 
 Daniel Golle <daniel@makrotopia.org>, Michal Simek <michal.simek@amd.com>, 
 Ralph Siemsen <ralph.siemsen@linaro.org>, 
 Padmarao Begari <padmarao.begari@amd.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Johan Jonker <jbx6244@gmail.com>, 
 Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Julien Masson <jmasson@baylibre.com>, Carlo Caione <ccaione@baylibre.com>, 
 Hans de Goede <hansg@kernel.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Andre Przywara <andre.przywara@arm.com>, 
 Paul Kocialkowski <contact@paulk.fr>, Filippo Falezza <effeffe99@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796465690; l=9976;
 i=effeffe99@gmail.com; s=20261022; h=from:subject:message-id;
 bh=Yo4SFH8NFUKahedb82qVZAo2U48wxaeVLaSwUH4gFs8=;
 b=sqQhRfFxSg+POhkXxkPjUCLyMqqiyrtmgJZAypw6DHGBHoxrJHrgMeXFLTVLo6IRo/J4VxOQL
 T6xUUNnzfelAFGEsOFDyj4KZBuma7uMopabiFuty5HR1F1av5Ovt8wP
X-Developer-Key: i=effeffe99@gmail.com; a=ed25519;
 pk=7PPwl4QILojrh+ATB5QOpvXVmmoxaxyLQhrLRLWEL0I=
X-Mailman-Approved-At: Sat, 05 Dec 2026 15:58:29 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In an MLC NAND each cell stores two bits, and the two pages that share
a set of cells are programmed one after the other. Linux describes
which pages share cells with a pairing scheme: struct
mtd_pairing_scheme, attached to the MTD device by the NAND chip
driver, and the mtd_wunit_to_pairing_info(),
mtd_pairing_info_to_wunit() and mtd_pairing_groups() helpers. Users
such as the emulated SLC mode use it to address only the first page
of each pair.

Port that API from Linux: the two structures, the pairing field of
struct mtd_info, mtd_set_pairing_scheme(), the wunit/offset helpers
and the three functions, with their documentation. U-Boot's
partitions point to their parent through mtd->parent, so add an
mtd_get_master() that walks up to the top-level device, which is where
the pairing scheme lives.

Based on the mtd_pairing_scheme code by Boris Brezillon in Linux
(v4.10).

Signed-off-by: Filippo Falezza <effeffe99@gmail.com>
---
Hello there,

no users yet: the next patches add the "distance 3" scheme, attach it
to two MLC chips, and use it for SLC partitions.
---
 drivers/mtd/mtdcore.c   | 107 +++++++++++++++++++++++++++++++++++++++++++++
 include/linux/mtd/mtd.h | 112 ++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 219 insertions(+)

diff --git a/drivers/mtd/mtdcore.c b/drivers/mtd/mtdcore.c
index e057b2cf3b7..0e8bd602566 100644
--- a/drivers/mtd/mtdcore.c
+++ b/drivers/mtd/mtdcore.c
@@ -997,6 +997,113 @@ void __put_mtd_device(struct mtd_info *mtd)
 }
 EXPORT_SYMBOL_GPL(__put_mtd_device);
 
+/**
+ * mtd_wunit_to_pairing_info - get pairing information of a wunit
+ * @mtd: pointer to new MTD device info structure
+ * @wunit: write unit we are interested in
+ * @info: returned pairing information
+ *
+ * Retrieve pairing information associated to the wunit.
+ * This is mainly useful when dealing with MLC/TLC NANDs where pages can be
+ * paired together, and where programming a page may influence the page it is
+ * paired with.
+ * The notion of page is replaced by the term wunit (write-unit) to stay
+ * consistent with the ->writesize field.
+ *
+ * The @wunit argument can be extracted from an absolute offset using
+ * mtd_offset_to_wunit(). @info is filled with the pairing information attached
+ * to @wunit.
+ *
+ * From the pairing info the MTD user can find all the wunits paired with
+ * @wunit using the following loop:
+ *
+ * for (i = 0; i < mtd_pairing_groups(mtd); i++) {
+ *	info.pair = i;
+ *	mtd_pairing_info_to_wunit(mtd, &info);
+ *	...
+ * }
+ */
+int mtd_wunit_to_pairing_info(struct mtd_info *mtd, int wunit,
+			      struct mtd_pairing_info *info)
+{
+	struct mtd_info *master = mtd_get_master(mtd);
+
+	if (wunit < 0 || wunit >= mtd_wunit_per_eb(master))
+		return -EINVAL;
+
+	if (master->pairing && master->pairing->get_info)
+		return master->pairing->get_info(master, wunit, info);
+
+	info->group = 0;
+	info->pair = wunit;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(mtd_wunit_to_pairing_info);
+
+/**
+ * mtd_pairing_info_to_wunit - get wunit from pairing information
+ * @mtd: pointer to new MTD device info structure
+ * @info: pairing information struct
+ *
+ * Returns a positive number representing the wunit associated to the info
+ * struct, or a negative error code.
+ *
+ * This is the reverse of mtd_wunit_to_pairing_info(), and can help one to
+ * iterate over all wunits of a given pair (see mtd_wunit_to_pairing_info()
+ * doc).
+ *
+ * It can also be used to only access the first page of each pair (i.e.
+ * page attached to group 0), which allows one to use an MLC NAND in
+ * software-emulated SLC mode:
+ *
+ * info.group = 0;
+ * npairs = mtd_wunit_per_eb(mtd) / mtd_pairing_groups(mtd);
+ * for (info.pair = 0; info.pair < npairs; info.pair++) {
+ *	wunit = mtd_pairing_info_to_wunit(mtd, &info);
+ *	mtd_read(mtd, mtd_wunit_to_offset(mtd, blkoffs, wunit),
+ *		 mtd->writesize, &retlen, buf + (i * mtd->writesize));
+ * }
+ */
+int mtd_pairing_info_to_wunit(struct mtd_info *mtd,
+			      const struct mtd_pairing_info *info)
+{
+	struct mtd_info *master = mtd_get_master(mtd);
+	int ngroups = mtd_pairing_groups(master);
+	int npairs = mtd_wunit_per_eb(master) / ngroups;
+
+	if (!info || info->pair < 0 || info->pair >= npairs ||
+	    info->group < 0 || info->group >= ngroups)
+		return -EINVAL;
+
+	if (master->pairing && master->pairing->get_wunit)
+		return master->pairing->get_wunit(master, info);
+
+	return info->pair;
+}
+EXPORT_SYMBOL_GPL(mtd_pairing_info_to_wunit);
+
+/**
+ * mtd_pairing_groups - get the number of pairing groups
+ * @mtd: pointer to new MTD device info structure
+ *
+ * Returns the number of pairing groups.
+ *
+ * This number is usually equal to the number of bits exposed by a single
+ * cell, and can be used in conjunction with mtd_pairing_info_to_wunit()
+ * to iterate over all pages of a given pair.
+ */
+int mtd_pairing_groups(struct mtd_info *mtd)
+{
+	struct mtd_info *master = mtd_get_master(mtd);
+
+	if (!master->pairing || !master->pairing->ngroups)
+		return 1;
+
+	return master->pairing->ngroups;
+}
+EXPORT_SYMBOL_GPL(mtd_pairing_groups);
+
 int mtd_erase(struct mtd_info *mtd, struct erase_info *instr)
 {
 	if (instr->addr > mtd->size || instr->len > mtd->size - instr->addr)
diff --git a/include/linux/mtd/mtd.h b/include/linux/mtd/mtd.h
index 1f97bc4fe11..0c44bed420e 100644
--- a/include/linux/mtd/mtd.h
+++ b/include/linux/mtd/mtd.h
@@ -147,6 +147,71 @@ struct nand_ecclayout {
 	struct nand_oobfree oobfree[MTD_MAX_OOBFREE_ENTRIES_LARGE];
 };
 
+/**
+ * struct mtd_pairing_info - page pairing information
+ *
+ * @pair: pair id
+ * @group: group id
+ *
+ * The term "pair" is used here, even though TLC NANDs might group pages by 3
+ * (3 bits in a single cell). A pair should regroup all pages that are sharing
+ * the same cell. Pairs are then indexed in ascending order.
+ *
+ * @group is defining the position of a page in a given pair. It can also be
+ * seen as the bit position in the cell: page attached to bit 0 belongs to
+ * group 0, page attached to bit 1 belongs to group 1, etc.
+ *
+ * Example:
+ * The H27UCG8T2BTR-BC datasheet describes the following pairing scheme:
+ *
+ *		group-0		group-1
+ *
+ *  pair-0	page-0		page-4
+ *  pair-1	page-1		page-5
+ *  pair-2	page-2		page-8
+ *  ...
+ *  pair-127	page-251	page-255
+ *
+ *
+ * Note that the "group" and "pair" terms were extracted from Samsung and
+ * Hynix datasheets, and might be referenced under other names in other
+ * datasheets (Micron is describing this concept as "shared pages").
+ */
+struct mtd_pairing_info {
+	int pair;
+	int group;
+};
+
+/**
+ * struct mtd_pairing_scheme - page pairing scheme description
+ *
+ * @ngroups: number of groups. Should be related to the number of bits
+ *	     per cell.
+ * @get_info: converts a write-unit (page number within an erase block) into
+ *	      mtd_pairing information (pair + group). This function should
+ *	      fill the info parameter based on the wunit index or return
+ *	      -EINVAL if the wunit parameter is invalid.
+ * @get_wunit: converts pairing information into a write-unit (page) number.
+ *	       This function should return the wunit index pointed by the
+ *	       pairing information described in the info argument. It should
+ *	       return -EINVAL, if there's no wunit corresponding to the
+ *	       passed pairing information.
+ *
+ * See mtd_pairing_info documentation for a detailed explanation of the
+ * pair and group concepts.
+ *
+ * MTD users can query this information with the mtd_pairing_info_to_wunit()
+ * and mtd_wunit_to_pairing_info() helpers, and use mtd_pairing_groups() to
+ * iterate over all the pages of a given pair.
+ */
+struct mtd_pairing_scheme {
+	int ngroups;
+	int (*get_info)(struct mtd_info *mtd, int wunit,
+			struct mtd_pairing_info *info);
+	int (*get_wunit)(struct mtd_info *mtd,
+			 const struct mtd_pairing_info *info);
+};
+
 struct module;	/* only needed for owner field in mtd_info */
 
 struct mtd_info {
@@ -215,6 +280,9 @@ struct mtd_info {
 	/* ECC layout structure pointer - read only! */
 	struct nand_ecclayout *ecclayout;
 
+	/* NAND pairing scheme, only provided for MLC/TLC NANDs */
+	const struct mtd_pairing_scheme *pairing;
+
 	/* the ecc step size. */
 	unsigned int ecc_step_size;
 
@@ -514,6 +582,50 @@ static inline uint32_t mtd_mod_by_ws(uint64_t sz, struct mtd_info *mtd)
 	return do_div(sz, mtd->writesize);
 }
 
+/**
+ * mtd_get_master() - get the MTD device a partition belongs to
+ * @mtd: MTD device or partition
+ *
+ * Return: the top-level MTD device (@mtd itself if it is not a partition).
+ */
+static inline struct mtd_info *mtd_get_master(struct mtd_info *mtd)
+{
+	while (mtd->parent)
+		mtd = mtd->parent;
+
+	return mtd;
+}
+
+static inline void mtd_set_pairing_scheme(struct mtd_info *mtd,
+					  const struct mtd_pairing_scheme *pairing)
+{
+	mtd->pairing = pairing;
+}
+
+static inline int mtd_wunit_per_eb(struct mtd_info *mtd)
+{
+	struct mtd_info *master = mtd_get_master(mtd);
+
+	return master->erasesize / mtd->writesize;
+}
+
+static inline int mtd_offset_to_wunit(struct mtd_info *mtd, loff_t offs)
+{
+	return mtd_div_by_ws(mtd_mod_by_eb(offs, mtd), mtd);
+}
+
+static inline loff_t mtd_wunit_to_offset(struct mtd_info *mtd, loff_t base,
+					 int wunit)
+{
+	return base + (wunit * mtd->writesize);
+}
+
+int mtd_wunit_to_pairing_info(struct mtd_info *mtd, int wunit,
+			      struct mtd_pairing_info *info);
+int mtd_pairing_info_to_wunit(struct mtd_info *mtd,
+			      const struct mtd_pairing_info *info);
+int mtd_pairing_groups(struct mtd_info *mtd);
+
 static inline int mtd_has_oob(const struct mtd_info *mtd)
 {
 	return mtd->_read_oob && mtd->_write_oob;

-- 
2.56.1

