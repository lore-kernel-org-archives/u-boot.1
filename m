Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99E67606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 10:28:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=j+cKO/BN;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=kn7eS3pn
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6FA23409F0;
	Wed,  2 Dec 2026 10:28:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VII15zodm8U0; Wed,  2 Dec 2026 10:28:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7A56940A33
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796207291;
	b=bmNsBEZxgoQrz8VoMg3spACIdKbVAASn0iusb23Lw7prH7+OYuo4umEJiAxjii4eAL8J
	 m0sR77pz9JUJPAsOtqHKu7DuZGc0TlouaAWu0UxA7ADaLvDTWWYUwOnwQ6x1DcS8stwpc
	 P+DeT+Whi5S7xGWVIr/19MxRN9TMSvw7I4OPLdfWL0pYj+U49A6Gme4fUDO1q099AvhvH
	 9g4JCt1vNnJmQLI2zahrQ6eLuSvacwxek6IQHmw3YE1uBXT8JYaCj866IQKPPM3LY7tJt
	 KvPeIbpVobM/KQ6IkFVYwKLY9HtgTQyByW9LJyrnbR9xQZdx8fAj3cHpKI8/DbzR/jw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796207291;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=LcqMOx4jnndg7QE3awjk0S1ewyycJHqa+Sty7Kr1Nuk=;
	b=LVlbiaidWWWfygGYIa3n6kVKKoZAoXqRnUAKgI8mY0iXLeMrfBeq0rjJ+V2aufsEIqzd
	 d15OgnFMSBpIYsvOwtUpDuhiieEc1XuXbhDeqkWEYe/0i6iv/R7+yAUHlPvhN9isA1CAI
	 KaRG4hEHw0xX5+t3SN2FsPr5BZkLv1E+8TJ6cjIBDeGviOuJLw6rQwUrqC5InbHGLvnOC
	 Ht7Atn+PRnjVYilwvOAOlfY9nQkziPCuVM0fppjbPwEjZGPhDBI5AIieybjCB2FATOuE4
	 jNbecNq2RbuAX31P6sMsRhwnE7O2EEG3uEzQKU4Ns6HMRWgO3utja9rSJIkzSkTMnWQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796207291;
	bh=LcqMOx4jnndg7QE3awjk0S1ewyycJHqa+Sty7Kr1Nuk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=j+cKO/BNkdCU9FT5fOqjmhqGCgdOa9atgUhuYZ5DsiAJgxf6tV2xMEv4UHH8bjyKl
	 Q29YBt7v4G8rU7vtMZc0EsszWLYrHcgy+VIj0gGcwj1j+aYXCCfk09wRKJ0y9N52+R
	 x3/o5yluGRSIRM/+aZuONysjz9K8QyLcXvxxZwfMUfbZzqr6Czdncm04Byp4kKkbtA
	 P9+kzM21nkNBy+J3glJisPkHhRGFi1RYiCYnwbxjxraamZBWgNzpqepi7AoAalSn9q
	 3WhzGt7UTSFzRiEDkoDXQhDW/zIZK+n2zWgwTObIxPaY9pcAN+fYvGgvd6T9Tpphk0
	 yvQMximlpddRQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7A56940A33;
	Wed,  2 Dec 2026 10:28:11 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D7CC4325
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:28:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C999180E95
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:28:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O5IfIoLvihsk for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 10:28:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B5B8280E63
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=kn7eS3pn
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B5B8280E63
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:28:00 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4a214c5c4c0so122766365e9.3
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 02:28:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796207278; x=1796812078;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LcqMOx4jnndg7QE3awjk0S1ewyycJHqa+Sty7Kr1Nuk=;
 b=kn7eS3pnYuhlm4atWONSnUpyDIwhM/owbIfuwM3/AM5VGZWaD3u1ID3IudIBGtyn50
 ZQIbnTv3TAxjqhV+74yeKZg06Auwc2w1ilDDULV25XDvRzzhBbI4Lhr+bofs5j2GF4Aj
 m0WsjjB2honfjfTA6mFdTk1+qZs9sRybWe6F4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796207278; x=1796812078;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LcqMOx4jnndg7QE3awjk0S1ewyycJHqa+Sty7Kr1Nuk=;
 b=azakmb4of96FiGl8t39wqKorwub6+4rPu/wk+bA//jGLg6Y65ut3jgVS/K8Zio3iwX
 CQJLibsdnaBVlS6gPpj/yUMRtrt9+jiJyiKoQc99RNzwtOhDYBwWDlWitFwjv1yW36M1
 eTD/El0K35VJvnzJuR69AOrartECeGcocOTTnydiiFkUYILW8N49SMQOpAd0aRBgNO2D
 4lnF3OHsLolfrExfekUAi/LYgHiWS5v2x38DPhJZB+cUvumTCkNvn5ZoFdYYCcuGbIEW
 ywiKsEnFEIfT1AEecd7SnyBQ7MAqp5CCXb8pGTa+sO++kJMBiKfyrgwiOTtawtNv+Gi3
 plDg==
X-Gm-Message-State: APuU4Z+lo25D6uX06jayn/L70PZ6vQskLSJ7SKppGuAmM8eyG/IIC8s2
 jSVS/ODzMHvHjWJjqsseO9w4HUtBQ9G7bMtBgd25nRGZhb4qJjn35ccLHu49/m6uJH4kTN8DGgr
 UVinX
X-Gm-Gg: AZFdTZdhlz/EPsRUkMWwdbijl8wVtFdEFAe9DAOv7ZHSKkAKF96TvCSdqq3b2893wHo
 uyfYI0sQuYPFroOT6/cvS6F5gUKKeK+RTIpSot9dyJ+YF+BtuxNHWvPbP0W4581wJCh9fdhNG7O
 NmgfA+0j8sjqV0/3+7tijZEcndLvHldps+U4hFve4+I++aZFbWGzynOhabzdBamgh7IL12Yn6XZ
 yCqIruzBjOl3GN28ePvqk/tC8pGWaGXgXeMgB1b01Aqxk/3ZevyQwmR5c6b1N7992D0EGX87uEs
 yI9EjZI1YQdK3LAMoGeFOqm09YMxqDOhbU0h9SOyTGWLQ11X0tI0x0PFz8opemC/sSeWBG9PGw1
 a3FT4siU/GJcuJzj/1k+so6aRyEP4Gx4X8peD925QzphXmKpPwF+URE/nb7T8fqzC59B83yY/SN
 9MJS5QKDzJk7Kw8Nhlqpp8xxkC7x1qPS3aYCqQnii5HYeB8j5AdB3f3CbBU61/z4g6lNunQSAf0
 0+bAorU3+lxVZ1maaMaZsoPOjXeo10VabLbvCPnVxNAx5orb+5x6NEDA/JbvQOKXVgJ2/ueauVt
 F+9/euSL49lvkDKZlAONZkP0fNyW11p3bEVc3xGIQkzR6xQ6UoCyidWvlvU0NcYJvFdJw+toHtb
 zzugY5s/lG7A1Ol2VvAlX
X-Received: by 2002:a05:600c:5307:b0:4a3:d327:6ed with SMTP id
 5b1f17b1804b1-4bb888283d8mr771125635e9.17.1796207278385; 
 Wed, 02 Dec 2026 02:27:58 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbbaeb1e4csm366823865e9.13.2026.12.02.02.27.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 02:27:58 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: Heiko Schocher <hs@nabladev.com>, linux-amarula@amarulasolutions.com,
 Peng Fan <peng.fan@nxp.com>, simon.holesch@bshg.com,
 Marek Vasut <marek.vasut+renesas@mailbox.org>, Valeriy.Yatsenko@bshg.com,
 Leonhard Hesse <leonhard.hesse@bshg.com>, michael@amarulasolutions.com,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Tom Rini <trini@konsulko.com>
Subject: [PATCH v3 21/26] boot: fdt_simplefb: add a debug message
Date: Wed,  2 Dec 2026 11:26:32 +0100
Message-ID: <20261202102716.572884-22-dario.binacchi@amarulasolutions.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The printed information is useful when adding support for the simple
frame buffer to a board.

Co-developed-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

(no changes since v1)

 boot/fdt_simplefb.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/boot/fdt_simplefb.c b/boot/fdt_simplefb.c
index 69c7c2e24c03..73ab29e29e9e 100644
--- a/boot/fdt_simplefb.c
+++ b/boot/fdt_simplefb.c
@@ -58,6 +58,8 @@ static int fdt_simplefb_configure_node(void *blob, int off)
 		return -EINVAL;
 	}
 
+	debug("Simple frame buffer at 0x%lx, pixels %dx%d, format %s\n",
+	      fb_base, xsize, ysize, name);
 	return fdt_setup_simplefb_node(blob, off, fb_base, xsize, ysize,
 				       xsize * (1 << bpix) / 8, name);
 }
-- 
2.43.0

