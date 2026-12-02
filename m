Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FBC9606A322
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 10:27:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NV6QWTlX;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Xgz7J1RI
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5E03A606F5;
	Wed,  2 Dec 2026 10:27:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BLjSLWFRSQOF; Wed,  2 Dec 2026 10:27:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B7E98607CF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796207274;
	b=cm6oavFlJE9cRYfyITyqcRGEq3jFEhRrJzWS87PTR9az5Soh+3mzhEifllCvlXzOyRvY
	 cGvHybzPlNZpIZjB9+3yD9LycYuRL0EXd6nTuf/rqkzVrgDBO7lzwmVaG1mSZv/73dtTo
	 bDYrP13oG75DTzT/Hc413arGln++gJs2EABVM3IAveIFwv8LJ0/wT5eXceIK5AtEHCUwX
	 BK7dqgm+BnEGwZzTjUg4DZ9jue7ysnKs3f0VNo5wfWFTm29h0HyZtnFCjV1hPd36mX1dR
	 GXnAFRGGsyXWo5K3dre8lupNDRf+Phu39KDjXLbv2S1HBXwm0hzOBPutSRi1L8qlmwA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796207274;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=dOJ5kbjUcJmrNp3GfxyHEWuKgwTZgy+EX8ZjP3RYXfo=;
	b=ITo0HeuuJ/INQ+6R/ynU+s4yzrH9NOmcpQZJHjLGsBKDm8CvGGyU1J0wJX5cG6wF2vFc
	 8UzJXlFRG0r2IOWD4R5ujKqne2OiW9JegclDidKYgZffyLVpO9IVtF3u65mCk5/UUF2kt
	 NeSCatNnw41stPCYsLOiR94l6HhLc0o6erhrmybzD2AHbdPJMNv+uz8aDEvk2IVBIrWL4
	 854+uCgPD9iKXztCtbZ0uKM9caUKbh5AxrX5dKKpUSXAf9UGrz5MKb71jnyt28CBv+IUH
	 8mkSabu+MLYSfr+WE6NKTEJnK6/Z1YDRdc6kJQxiXxZAuiIFnF7zu5ZoRuK/bVYefOw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Xgz7J1RI;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796207274;
	bh=dOJ5kbjUcJmrNp3GfxyHEWuKgwTZgy+EX8ZjP3RYXfo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NV6QWTlXkngf0wRVCLjkqYsLVrW7v0YI8ThBBHEGHynjoJtyvd9Re5UEwG81drQ+v
	 dGRJJkcIFjCX5webUOq/U1pq07MYlGf844HpZwEK+0ydlkXZWQFOm8yKW6CqjpUi4Z
	 6evkfVGw2zpi1o2pwoLkFBSm3jZfLjXRmxMlz5IM/WW7CZLPKzzQnIqxWCKIpQeA/Z
	 DXwxuWLh5Gc9MuUvE8jt9D4sxgqTRHWKjuotfUoFEpeLG6SRIyZXKWOycLG08Gep+4
	 +kwuGjboV90GvXkPJUNq5aGyC9Itfdj3Ttjrqfy2kjBaq/XCoJsfOA8D21fyAFn/IA
	 BSZewUy9m0z8w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B7E98607CF;
	Wed,  2 Dec 2026 10:27:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 604BB4C2
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:27:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4628C6079B
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:27:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id H9vXV5_gJeAW for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 10:27:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0C50C6077B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=Xgz7J1RI
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0C50C6077B
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:27:44 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bb6886d30aso122750375e9.3
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 02:27:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796207263; x=1796812063;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dOJ5kbjUcJmrNp3GfxyHEWuKgwTZgy+EX8ZjP3RYXfo=;
 b=Xgz7J1RIdpgEDLj5wBra+U4rLDh8+eN8I72lTlkDZslOVdfmAcFIcSxWCA/TaPxafd
 8LCQhktkEpeXJl8FHuNOgGwOoFa0brd4UlgCys4Gd+y6STabIHeaaNqJYH1RLJX/VgKR
 wR90+qOXh2vOUCRrUyL2IvaJksZBz2zO/gBBY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796207263; x=1796812063;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dOJ5kbjUcJmrNp3GfxyHEWuKgwTZgy+EX8ZjP3RYXfo=;
 b=SGlOaHZq7iT5+w9BfXRdB1mBgiiu2Rrj8OcVuLqoPwLd5aW8XAGOgtOQhFS6Qj5Zuw
 OoQ8VZcbxGY2TuS/2l7R6cGfirfb0eWvzDWRSfBRlahp8ApZwHyh+iVaQbyDU5OtT9Cg
 e62CUCzBFg4OvtbaeF3ewiJPAuG27whvzY+ncdFt5+K94DfKVV2F9Geu1llghuazh+Fy
 49Ku5YX95Dna/6aaXqPZyzvQ7hSYQ84I+tpvvgmQOhxMMyorf2XuBXOqoFckj4/+6zTZ
 5wR46TEKxHCUg2BrChucvRNEP3EAISe38EQ28awy1/ZFMzYaBZEd+bFAcEx/2n6BvJjn
 Spag==
X-Gm-Message-State: APuU4Z/t2XyrKPLWzT2uA/G9O4BoUcSBhnwKoO5qWx1ilsnhZWp4hT1z
 XY3DTXuhVadzykDirtkcSiQfGfYWH9eavaTf7uG4XDZ9AYEdJl1ehaCuR9c5nxDx+3NljuD9dpJ
 XEP0J
X-Gm-Gg: AZFdTZdFpSEeB9Z2zqCbAAmE+blSioTPo2G3FRzbjiF4aJJgF1gydZpUxt6gZU6zmwb
 lDLSk9CZXg+j1Zb9p/mvN1banVsAE98DKku/r/FP05njtxFCq4nPIzxq7a8yRj6FBZhH+FR1vt8
 mMOsf2APi2Pe3PyuisaiW/M9WWJpKXup+FWPfIgsU1em4bmHfEPS02F+Xu6r9vWpzqdRu0YoTOT
 r8YfaRNtL+c+w/Vt/cK0OUWkV2GEtiB4tNDnDdDa3gF+1sS+Nw2V/jZpbZProj3oCivAPF23PEV
 /dvNkYjUdSwlctNn8Rw+pJmo+wHwTZnAt7r30sUcjl2vN2nBP9Bjg8FegBdrQs9udVY9q7qjX8u
 m6Q3UMnTChX+X8iGoMpue6nI7zKM135Sd50YBoV6YwRGDgO6eZS/3l/KL01I+0Sd6Vo90KaNi9v
 mxlTXz/0oG5TlNp7Oo9+Q0ErCmBY0D4VSNmYVVncMaAmj5jCo5wM5skTKiVwWrqfp1TrigJv9nm
 15IVTYZfPoXZgkZYT/4cIeQAyUG6M9lCR8MnUieuyp5EWEZk/h6MLK3TN4ryDoPyx+z97d3Rg6D
 Nwzl8iq+wS8Xlwehqzih1HButJ172OuHw0glW2So+sJyMNJmYiMQ1EtQy3QjJ8Amg7hIGdIB3NL
 KPPUg5xLsqpK4M/rogsGv
X-Received: by 2002:a05:600c:a43:b0:4bb:d924:fc00 with SMTP id
 5b1f17b1804b1-4bbd924ff78mr20786275e9.33.1796207262849; 
 Wed, 02 Dec 2026 02:27:42 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbbaeb1e4csm366823865e9.13.2026.12.02.02.27.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 02:27:42 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: Heiko Schocher <hs@nabladev.com>, linux-amarula@amarulasolutions.com,
 Peng Fan <peng.fan@nxp.com>, simon.holesch@bshg.com,
 Marek Vasut <marek.vasut+renesas@mailbox.org>, Valeriy.Yatsenko@bshg.com,
 Leonhard Hesse <leonhard.hesse@bshg.com>, michael@amarulasolutions.com,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v3 11/26] video: mxsfb: add missing space after if
Date: Wed,  2 Dec 2026 11:26:22 +0100
Message-ID: <20261202102716.572884-12-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202102716.572884-1-dario.binacchi@amarulasolutions.com>
References: <20261202102716.572884-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix the checkpatch "space required before the open parenthesis '('"
errors in mxs_lcd_init().

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

(no changes since v2)

Changes in v2:
- Add patch, split from "video: Update mxsfb video drivers for
  iMX8MM/iMX8MN display"

 drivers/video/mxsfb.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/video/mxsfb.c b/drivers/video/mxsfb.c
index 71429a43e064..d7a6214e5a6f 100644
--- a/drivers/video/mxsfb.c
+++ b/drivers/video/mxsfb.c
@@ -155,13 +155,13 @@ static void mxs_lcd_init(struct udevice *dev, u32 fb_addr,
 		  LCDIF_VDCTRL0_VSYNC_PULSE_WIDTH_UNIT |
 		  timings->vsync_len.typ;
 
-	if(flags & DISPLAY_FLAGS_HSYNC_HIGH)
+	if (flags & DISPLAY_FLAGS_HSYNC_HIGH)
 		vdctrl0 |= LCDIF_VDCTRL0_HSYNC_POL;
-	if(flags & DISPLAY_FLAGS_VSYNC_HIGH)
+	if (flags & DISPLAY_FLAGS_VSYNC_HIGH)
 		vdctrl0 |= LCDIF_VDCTRL0_VSYNC_POL;
 	if (flags & DISPLAY_FLAGS_PIXDATA_POSEDGE)
 		vdctrl0 |= LCDIF_VDCTRL0_DOTCLK_POL;
-	if(flags & DISPLAY_FLAGS_DE_HIGH)
+	if (flags & DISPLAY_FLAGS_DE_HIGH)
 		vdctrl0 |= LCDIF_VDCTRL0_ENABLE_POL;
 
 	writel(vdctrl0, &regs->hw_lcdif_vdctrl0);
-- 
2.43.0

