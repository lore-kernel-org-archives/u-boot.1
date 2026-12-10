Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F1B606A684
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 11:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XbEi0lKD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i8ZPQcS9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 597FB40C11;
	Thu, 10 Dec 2026 11:14:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 05VQb-pePK_f; Thu, 10 Dec 2026 11:14:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D7DFF40C09
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796901252;
	b=JKFgVWumIxtHoiJASanPIJo/V99PJKi+faBZP0QNU5+YMzJ4Tk7lr5vdoY9NUNz+hMEF
	 2MyCwIaJN7ILq+s+vcAP021tJIfnVhp8yKJA+F3Sk6eaNs6YhQPycjjyGlB0vKW2zl532
	 +mAvSoD00UJCKxBTEyTp5qILl4x7hUHGK4I3kjiJZGvOmsq7uQeOUej22PrB8wUJ6pWWH
	 oJvlJTGxfwKLe3x96l3oQ+2ydIG7vS4Y36Zsh5q0qGtqPGjOoSpfBQO5T2ciAQgp5XTrC
	 BJdfYRoHejJhYLj/VDao7g8Pjvp5TKykd6LBrC9tscpCG5pQyg85/Acs+CqQvI8qOZw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796901252;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=9JiVw9fwDHkFV+tE5T8MoOMVziz+IZmHAI1VSpdocmg=;
	b=HNmbVbvn2DvViHDJNxGqefXd6FZ4mfvvryhvMvYLXA3kyCwd+wuOoxCB+wbRmvYKRFgl
	 8hhj0JHdKmbLFeuW9DrBAAE3xelgvOInl72M45MnthPEiH83yJA09vcSyZvE6hH1HgMTG
	 6K6cG35kiDQCQ2E7Ien8B7bOtfJmmuTHWXtU/tJrljC5bwwsix1l9DCzTvh7fAU/h1aIh
	 i07x9W090MKYNuHpK7MIMYR6f2xCzp+0OzKvZPRiKen30FFGSh/b/H70xkIetxL61HA1u
	 IrUXIS4ccHJAEuWZxLdsSsXSCGdxHIMtIYGokWHZfTSLl0VyXnGBIf1OC8/PtdBjx4Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796901252;
	bh=9JiVw9fwDHkFV+tE5T8MoOMVziz+IZmHAI1VSpdocmg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XbEi0lKD8mmLX2BW69NhX32LyEagVm6+5ubiHpyntNIJreFacD0007A4xDx71z4Od
	 5pET0NtSry0pyDVfJ3I34UQfQz/n6Gpz3QIoTRP5rR4Xp2TjE/4VhVM3k0bjpJJzNh
	 ttxENnVXiaB7S9a4l4PqnPjsDotcmfL6qTt4Qt+HvpxDUfh9FjSKKptrmztSkDkdkL
	 ZVlqC4s5sgjYgdB6smzjphNlPgYF8ZO/ZihjNVxNzNkjQ8pXDK+cFrmEA18KLPZSWL
	 IfUXFQx1pYGHHCM+vuSGy4JIDO8Oc+Sl73CMBhXVZ51nxeYJhiyKnhfWmiBpVBIXqJ
	 +xhd4VzTP44+A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D7DFF40C09;
	Thu, 10 Dec 2026 11:14:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9C26F111
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:14:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 605CA400BC
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:14:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FI3LdguFjlsf for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 11:14:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8E5B440071
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=i8ZPQcS9
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8E5B440071
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:14:06 +0000 (UTC)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4c84abcb7bdso318855f8f.1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 03:14:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796901245; x=1797506045;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9JiVw9fwDHkFV+tE5T8MoOMVziz+IZmHAI1VSpdocmg=;
 b=i8ZPQcS9pcLPUaLDCbPl+7vTSE5tW8u+RVbK7oUIf6YOxm1xdsWWPsHlsprljoN9oz
 a/so3qBtAF7LJ3VRnDj88armP1ojHgIZskX+2HUf7MpTXR96m/bfbJm7xLGBwaN30t7D
 2twacKT5/lWLJmA57QVoyCNifuXCzfO/MkyOff8MX6yLN6xljHThC8ukFzaIM3ywTLVM
 P78OhZ1RzBgCcSuA4MD9BSE2HM8u+cItq/snJQPpm2SJRKyh2h3DJQjE5L8TCmNl1ftA
 xD3uqR7zxoW3zz/MWbHtfzh4XaMAG0z4nXrVdLvwGdzfausboN7T19mn+mgmpqx8ljVn
 1plQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796901245; x=1797506045;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9JiVw9fwDHkFV+tE5T8MoOMVziz+IZmHAI1VSpdocmg=;
 b=yzYbQKtrTLhwX1ZPaKXG8VnqUWsZ+7d6ZlHcRMTHsht80IPjRilRsDMlJtDrHNz244
 y2VDNyF7srtTwBI/gIciT2uz9amqlHLtxkZrVoJ/YqZjV32pPFUbATZxf8OlyTgIGJ7h
 RX2kkPM7Lmj6ZLxpYivVmflbymOmjU8ZNtywz6xFsQFIrhzr7ngQXMGTMLkqs6M3JaBs
 mZTukejaBYsvtDhOfuZOuGYYnzs+gqmcKneJvONekeFvPcnR0ewX/FrJeIbdCYlde+wQ
 hUqJG0CI1iXiFbmf8YVfWeyZIi4gbnejsLnDTcsI/xeG+HavLdxygfsvkUxZsIKy4a6N
 gR/w==
X-Gm-Message-State: AB4q+uFTWegXFBmw89h2t33n6hl4iCkwCib3+3cEa9oktdpdkvXo2moz
 /8hodojsii2aslfMor8LwyW8TcbdQ2YvqgTidzQ5BhB1c16db+boYqHesGuIBHnohtk=
X-Gm-Gg: AZFdTZcqibJMypm2lfe/AnwQhcCPHzMnjss8+O7BvnEUR5TfZpld9C+kJjNfrwQFBC8
 CWOy/sbBhlQRsFgryhvJML4nL+c8tINPVVRiWa1TmjC4p8NbYAKVbTHN++gsDdGRqtYprVYemYX
 xgppZPsX08ePPZoiIXFNCbKUj/vH/RocEPDr0KukEogRb4ebqaxQ34LuIkIuiux2Fn9JUmaffQB
 h77gzZS7JY7DVG59tERv1uPUq77RcS6JmiXixhrYolL2Rol8Wbg2GLUB/PZSfj5P8mwiq1BLgJ2
 3aINhBwPlkszuT0h/vIdd8wiED8btik/nPePk9kJEGTE4TQ/m6uVzO3eTcLTDEKzTf2sy5yOmnH
 eHlXBzazJ89ynJ+O5ncPE0/VQ13deiqs4jK7wu+Q1ntgA49MWdOdzhwiacVPUdiQd/Rojkf9Etj
 H/oDi58BZBkWrc5CRnC/r5F+iU/U7bwG/K71oayFLAURXKP0QtjfgdPVV+fThdytm4y3r9SgjL+
 UcMvt71mrAeGHmhy9yQiT6BiqrdTazB2ohJjTeDsr+Totm2uDfO4MxHacuG/AcfUCaAojKBYyLA
 GqPrKaK1bwToE8e0mOecKKUg8FOuKDvs/xuF5V89Fw6pxTUb/i0=
X-Received: by 2002:a05:6000:29d9:b0:487:b50:101c with SMTP id
 ffacd0b85a97d-4e040259e0dmr7829389f8f.5.1796901245109; 
 Thu, 10 Dec 2026 03:14:05 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029c81365sm12676324f8f.52.2026.12.10.03.14.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 03:14:04 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Kever Yang <kever.yang@rock-chips.com>,
 Jonas Karlman <jonas@kwiboo.se>, Quentin Schulz <u-boot@0leil.net>,
 Simon Glass <sjg@chromium.org>, Fabio Estevam <festevam@gmail.com>,
 Fabio Estevam <festevam@nabladev.com>,
 Elaine Zhang <zhangqing@rock-chips.com>,
 Ye Zhang <ye.zhang@rock-chips.com>, Lukasz Majewski <lukma@nabladev.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Johan Jonker <jbx6244@gmail.com>, Chris Packham <judge.packham@gmail.com>,
 Adam Ford <aford173@gmail.com>, Neil Armstrong <neil.armstrong@linaro.org>,
 Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Carlo Caione <ccaione@baylibre.com>, Coia Prant <coiaprant@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [RFC PATCH v4 03/11] tools: rkcommon: Add RV1106 support
Date: Thu, 10 Dec 2026 12:13:49 +0100
Message-ID: <f1eecf05012a2104213a2f6d516868fdd8f69d63.1796900951.git.angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796900951.git.angelo.compagnucci@gmail.com>
References: <cover.1796900951.git.angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

From: Simon Glass <sjg@chromium.org>

Add rv1106 to the list of supported SoCs. Like the RV1103B, it uses
the version-2 image header, for which the 4-byte header tag is unused.

The RV1103 is a package variant of the RV1106 and uses the same boot
image format, so this entry covers both

Signed-off-by: Simon Glass <sjg@chromium.org>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
(no changes since v1)

 tools/rkcommon.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/rkcommon.c b/tools/rkcommon.c
index cb904db20b4..38be0370a34 100644
--- a/tools/rkcommon.c
+++ b/tools/rkcommon.c
@@ -153,6 +153,7 @@ static struct spl_info spl_infos[] = {
 	{ "rk3568", "RK35", 0x10000 - 0x1000, false, RK_HEADER_V2 },
 	{ "rk3576", "RK35", 0x80000 - 0x1000, false, RK_HEADER_V2 },
 	{ "rk3588", "RK35", 0x100000 - 0x1000, false, RK_HEADER_V2 },
+	{ "rv1106", "110C", 0x40000 - 0x1000, false, RK_HEADER_V2 },
 	{ "rv1108", "RK11", 0x1800, false, RK_HEADER_V1 },
 	{ "rv1126", "110B", 0x10000 - 0x1000, false, RK_HEADER_V1 },
 };
-- 
2.53.0

