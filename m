Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2598606A324
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:55:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ARoBRfDC;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=it3oMbmc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C876A407EC;
	Mon,  7 Dec 2026 16:55:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XaUCP90TSO76; Mon,  7 Dec 2026 16:55:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C1DEB407BC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796662530;
	b=RD3FOmGupdSHZVZmcp9C9LqOiE5e9zu/7WLGTadZSMSYylyVnoESatwH+3tHrH+jWgfC
	 jF6H5ouNoPOJE6drcFfP4c1n5k4h7lhb4E3wPtZBXAA36VcvShaWfovfQTSKYx7CAIkPf
	 nH9kqJXsIGPFW9PllL8dV6YbdylV+PZ50smQXKKo+T+Hz8injiIWoJL4dlD6JYrxeoqfB
	 /qFf9t5SFdsyae55O+QDLcn7WJXxdXIhrhReXQB8fYrXEw6ujg2TQMWShvR6kaNxTWy8R
	 iytGz4XRo4MxhLbBEOT+HWRM6X/vwd+7h2nEEmAB/eEyKLeQO5dy0e8z3NPOjNnlrlA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796662530;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=LcqMOx4jnndg7QE3awjk0S1ewyycJHqa+Sty7Kr1Nuk=;
	b=GfKrhrnPifd/3qZRI3JJ21l52MyqsedBDrqVuMdJiQ5YTS0xFr6if6yf/k/iZZnArrLQ
	 3pTC3e5RVnz+mI5Wkox/q3foYLe5gzRDUqoFjhsH2HokldZU5RzMABP/B1w1Mu7Z/gzRO
	 P0AZaaPX/sU6QJmhTP7DsAXFVI+XlbQNrg8+DCg/y4EPZ4t+pZlkNbq6PMJ/H2ROyIdDz
	 LoNZDxikVzU2owjSfuOM1qnFjomY57zt2asVXkZ1qA2DMTky2b/w4IWdvPS3UyBn9OjoM
	 BNBq/VNM5FmrRa2m1YAUK98OqRd7XaeRMRPLBQfFrNf80qQlQPrGiduzVsRyt2bbc9A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796662529;
	bh=LcqMOx4jnndg7QE3awjk0S1ewyycJHqa+Sty7Kr1Nuk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ARoBRfDC0TG/BPnY32k9jEJv8PkF0Q7H/4sN3calTYMaobplKlel53S2f06cjHIir
	 rTdTVt8LuG/FBG2wsUaaqwOak+pkMSxqUwrwq4Qg6rpd9YqXbgV/XkPbo5m9RedCDh
	 6UJzZ7YjOozNCPv1RmDAuoyVENCI70BShTZG5YlX46kYr5lDfhgEzG5B7tC1XDZjgm
	 cU0fM8a0GVHjJ8cVCYxQlQnpNkwqirg9lYhzcTvOXsh6CecquvYRKwqi0pijWuUZ23
	 F0PAAbru+eUTdFl9jKZHzliwXTI4I4cg4H6Av1iRYMAPS5R5Hl9DFz+ep7XsSAkAg6
	 ufxHvzLxRGK3A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C1DEB407BC;
	Mon,  7 Dec 2026 16:55:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 75291B6C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6EAF740085
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PDeu_4HLfv75 for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:55:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9310A4010C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=it3oMbmc
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9310A4010C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:23 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso32329265e9.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:55:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796662522; x=1797267322;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LcqMOx4jnndg7QE3awjk0S1ewyycJHqa+Sty7Kr1Nuk=;
 b=it3oMbmcwMRwlaJc8p3ySCcikrH2uFHi8RAe0EgSlmrlz1ZPk3nADSfdRigIU77hnB
 KqpV3fUqPMjLEFUsG42mVnT5lB5MB2VOetp9Sb2JByJ6JMBr3cISkWZg/rEvO8ZEFhZh
 YidjStlxSHI4l3NshnHGPMM/m8swPnEhRxhvM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796662522; x=1797267322;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LcqMOx4jnndg7QE3awjk0S1ewyycJHqa+Sty7Kr1Nuk=;
 b=QJdrxzJqQOFx6jP1ZLOcVjXlzyOoIS/bqPzJVZyC8M0lrKzlcLR1vlEIkY6DtDm2AF
 UefM3dTZI72A9F2Fu5O5dHGlJ9EV8jqeqIImvcXY1KKIF/Bhaf2pxNIJ/WkJFiLvNiy4
 Q3hzKP5Uwgc+ZTwXJk3BFV+3LyveITttZLe248UQsULvKYwxSkipsUnP8Yxngu6AD2NS
 Q+/8fAFMBAOBya+wK3lHRsMrtu3KgFOB0CqZdBzBVyTAP/uDtavr4T9tbKe5cVIKMBIY
 90jwBaaPQs/VUCveOKtDgH/0aQwOQHdANKf82iUg1Hbk0NavaHV095ZdtBVfc8/T+yeQ
 JpQA==
X-Gm-Message-State: APuU4Z8QQN4ptzc9CWHassM+yMfjfG7Nw2WBCi1ZI9/QzNGmjiy8CqY/
 wpo5WlV9hHmCvqkSJ4nTh4msIjT8hDtJmhubIQXjkzxHBlYGHsWEgzyHDB/u55XGdhunHOV2vxA
 MZZEy
X-Gm-Gg: AZFdTZcDINYsrSKx+iovl/FZWb2Z0fzbhQ3KPtQu3nMPONHOvLDbmmpM37/QRzP4xSn
 /QTTfKijqcvOpwSoVpJT64JxUnU4DWHJKNyoiE8FPUe34W6HJaX03T8EosUtermtZDbdTnrACxB
 IOWAn7mC+0BfCHYLQ5eAWB268p/k51I4qvQhK2aqElQeYqtIXM0SLv5BebYYjx0cgk+uULlI4hG
 eVOn3kgsthNsRxUAv5mJTEPuU8qcGOSUA8mblxtFLn9KjN1/n4zSi9d73vqkcYE/4KLjYtLDN1Y
 jwME7wKk/DH7LkEiresC8DEhYrmiBn81Iw2cvkyZBoa5UkuFHgAPgB6OJ1X7Dkf78M1U6CsX4km
 Lc+wyoRn4C/tw0QB786o5VbE7qA0Z4tEg2jk84N9m9EBdRr7CMhUJENU6dM5F/E7w7M5QCb4N9O
 7i3r+jTkiZZEbhcRppNUxHkfIF7S0l7zxtqqWjlLM59Jb0ToUPGCDMJ9lcLNbazlnKqr468oK9Y
 o0mtXyxfULMJdEhPtERS4NklIFoh8sO7OWzaUFoz8n4+lMSionbDg9HjsN70J8yndcmAfQcEnIQ
 rSFtJEG5XpuA6WsXhl8C2Yz/w0iKtj17mtVXYrvB767V5Qlaru/vuPWlwo68oQXO3E2uICzJAse
 DX4mYfhOcRWqcoLNovJaAeozblqd4rCejpI/1t1zjVSnP9R7CuV91TXAQH6lfSD0a6j34UnjrAl
 1ecguDpB9wR4WoAj50vYgkzAqfKw==
X-Received: by 2002:a05:600c:8b64:b0:4a3:5991:718 with SMTP id
 5b1f17b1804b1-4bbeb89563bmr221783315e9.16.1796662521732; 
 Mon, 07 Dec 2026 08:55:21 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4dbf82ff3adsm4717316f8f.19.2026.12.07.08.55.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:55:21 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: simon.holesch@bshg.com, Fabio Estevam <festevam@gmail.com>,
 linux-amarula@amarulasolutions.com, michael@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Tom Rini <trini@konsulko.com>
Subject: [PATCH v4 10/12] boot: fdt_simplefb: add a debug message
Date: Mon,  7 Dec 2026 17:54:57 +0100
Message-ID: <20261207165503.1402830-11-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207165503.1402830-1-dario.binacchi@amarulasolutions.com>
References: <20261207165503.1402830-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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

