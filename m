Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26257606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wPstCVyU;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=eKF4MCal
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F00DC60733;
	Mon,  7 Dec 2026 16:54:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7haZ2gahl3c9; Mon,  7 Dec 2026 16:54:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E21096072E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796662444;
	b=gU1H9r3TJoRlzbsIEzQJnzoRXdHF6iTJb5H+NNPJwDYNJF533z54Q7Ec1xFA0EJPCY91
	 2LxAWBNe/r+EpKg3U+8Rk1GsfDJnzT4xvdOQTo4EHa3yrgJtOaBB2qLPcWSbw9w5mu5oe
	 12WOPTusrtRIwnZrXnJhtz3grOZceIP9r2Ue1ltOVlFeX8hCJPCth4ASA74e8fAM7nUB1
	 L/j0UA4Fk07DShz3u7U75BTau11tsa3rtpNJyb35cWj9wY9UraxdXU1DkQK7wi2IRCKqg
	 2NO53BTb4L3mc/6Z76I96h4jMwCg6RKG76tehx1Rbjab0jC3qWFkz2exTFxdGRyiQVA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796662444;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=mh8Rw5rAtLlOmhm5d3bmY/3CULOe7njGbL+pQVLJ1IU=;
	b=Srj/12N1YQa/4pzKOez+3y3+x7hqqPEQ0OY4nttc2OsUdlIbN3iGL6nER/OWElkCGqIT
	 bIFX7YRM4FVrj5p5Rj3hjgs2gqV1uxNbuS73OlzPl/Jehouz7zVmHvfhnl4TJV/JvJJ2e
	 mD3D/oHJE0GUi0VlUz/33l9eHasImF/U2H2IWTnWFeumpL2XoiL3XWxWvglEVdXQD58Da
	 IkQysP3raa2j0d2ozwuwM2ElMnIj+KKO3gYYforIEfhwuU+UkEkBDs5n8bbvvan8hq7zi
	 /KUSZv3pPFBAOgEoCjFj11npckKvQMtefJklF1r2v0J2ygDq3YBj2OvnzsOKOn37xHg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796662444;
	bh=mh8Rw5rAtLlOmhm5d3bmY/3CULOe7njGbL+pQVLJ1IU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wPstCVyURnrWpSwAspxJ0+F688whz5sbIZ5ewPasCNvDlwV1oOZ04/sPhg5thP3I+
	 eLveJKB+bdhn6rp17HFXwhYqAbdeZXs2FxtrQoW1zv2QMxC3Dmh0W0yBiVXsLBAry9
	 np/gO0dhpeevSWz3rE5ewvSuPXfUcT34Y5JpBhgm8y7lMwivwumoU0Vqw+NWGj0JyE
	 XNeRGJHOweWcqBjvKDx+f5xpjrbvtabziN5xvI+6iOcaTZHRY4/AIuGf2NDHb4an4i
	 jbReuu693qPVwXvHhpsTTJfj28WNlwLgOkMHUwExIzX7/ODim8NmjH1teXFVv4I9M0
	 Pdd7ovWe5oCvQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E21096072E;
	Mon,  7 Dec 2026 16:54:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id ECF32B6C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:54:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D426C80EC6
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:54:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZPCY5gnanYbz for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:54:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CEF3A80E12
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=eKF4MCal
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CEF3A80E12
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:53:59 +0000 (UTC)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4a34ffd3e39so2161447f8f.0
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:53:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796662438; x=1797267238;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mh8Rw5rAtLlOmhm5d3bmY/3CULOe7njGbL+pQVLJ1IU=;
 b=eKF4MCalYQo5du4RQo10qXFqZ72Os8h2eR+vIzWoF9ZHUT9Haww8nylXj/iqLS6XIY
 mCZJkoY4LKVhjfiuH8v+kMHEB0BxJtrn0GLnXhsF1UfeGZkKe5pEW5p1Mm1MxQxcLxj8
 QDMro8yrh5a8i+NdZWm9FKpLqOtmt+/CNKrt0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796662438; x=1797267238;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=mh8Rw5rAtLlOmhm5d3bmY/3CULOe7njGbL+pQVLJ1IU=;
 b=JP+t/RIDwZswo8lEeodhalAkdDwi4MolchxTE3lLQ/6knkvu92CK+zrjiQbgoe5m8F
 2Y1FJ9LhFK7yTCe7Rv/hyMN8yleOEya2KT0emi48iYOwzuBlpPlGU7BWDm69M45QGRBQ
 u/shM/RhlHHcFi5fHZYyVhkJW/MySePEajklv3yj6xCYYR2HbVuAd1WR8+dMEHgDsIUx
 21CYxeDEExI98DB4wY3WD3Yi60YONshFk48JsGuHaVu9nGBhuqH5iTUSv6+1/IdSAe8I
 6X9Hj5vkIeDVqFigNp+u82vGTpnZEQAgvZM9acp5S1brJJounQUYcqOMUgNPurR+AGIh
 Jc+w==
X-Gm-Message-State: AB4q+uE6BCySSIxys37qBbpVz+ltqyot+jK3h12nHx+ygmGrU6/+ED7g
 oR9scyX2GOMIcyH0P/jq3PlUGtZdGImJUwaC7XbXLM8NhyzmMXMP6yEf2va3y66IE6uwSxj2o6i
 s1tmZ
X-Gm-Gg: AZFdTZfT/Zfsc4RjeJzgbahCZdSzMRQh5FWy8Z/OAho5GIYSzeX+A5xrXDQJBgCyx6u
 MG18W1Mdnza5shfnxux+8g4jXxj11i+YoMLxAH3wEzGSTJ0G0fzJGtkKU6+AjRWxaDgvhhgdxx5
 eKv5HU3029xtyteYDC2+XwAEMLjSSD4/nbO8JQUhV9M5C39PKBbLUIx4x/wBkhyKLnf60EeOCxy
 CYxEqiWnnVII+FbcQUVmz3mlCVBrxPmJWMZI6CQ7Fx1cL/59n6sDWsjCRnoUzKPJ1TK4LhalQa3
 GSCHtg1x1nAzYTMmSNh4MnxI+V/Um1ihH3lWP9tJLAnkMUd97A6+/RVySEuxL10BeEqEJyUPBFy
 8PDHr9S2pLC9ibmIgY/Na+sAB8zX/mFIL48RgW50VFjATbPhPBrk2LL00X2Lz/CfwPH0EIJbkGh
 C5oYwf2OwpToT9k7zD08hxEhXxucXW9JEXYo9vJVlismnNNB3mU3ys9fBjeGTeCDPEc34kQ5KYY
 7lznjEuq+V9RTUZKkv5tsuiCjLDQciUy5qndCd3Y4XXDqud/Xv0GdYtnZIfYmNmvkMcm0Px2aQS
 9IGdNHG1ByiQvwnBGcmflokkOy1NcqKGwbCTEJED1tnxV9I0mFd1K4Qvl/B8gFyDvHfrrKHaZ8h
 EnoKTxT6EUFmafVQvuBEZaD3/sRkWpjzUGunrjyCkpsZab6Z8QrVgWX7+VhTSsFnR3XlXsq+NrY
 ScbxnnGlTg8Demzy7bY8oGwPb2xA==
X-Received: by 2002:a05:6000:603:b0:49a:fbfd:92c4 with SMTP id
 ffacd0b85a97d-4d1ea69e2ecmr22501031f8f.29.1796662437671; 
 Mon, 07 Dec 2026 08:53:57 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8d22sm27042232f8f.39.2026.12.07.08.53.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:53:57 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: Peng Fan <peng.fan@nxp.com>, Fabio Estevam <festevam@gmail.com>,
 michael@amarulasolutions.com, simon.holesch@bshg.com,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Lukasz Majewski <lukma@nabladev.com>,
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>,
 Tom Rini <trini@konsulko.com>
Subject: [PATCH v4 3/6] clk: implement CLK_OPS_PARENT_ENABLE and
 CLK_SET_RATE_UNGATE
Date: Mon,  7 Dec 2026 17:53:39 +0100
Message-ID: <20261207165350.1402014-4-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207165350.1402014-1-dario.binacchi@amarulasolutions.com>
References: <20261207165350.1402014-1-dario.binacchi@amarulasolutions.com>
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

From: Michael Trimarchi <michael@amarulasolutions.com>

In Linux, CLK_OPS_PARENT_ENABLE marks the clocks whose parents must be
running while they are reparented or their rate is changed, such as the
i.MX8M composite clocks, and CLK_SET_RATE_UNGATE the clocks which must
be enabled while their rate is changed.

Support both flags in clk_set_rate() and clk_set_parent(), reading them
from the private clock like the other CCF flags.

Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

(no changes since v2)

Changes in v2:
- Rebase on top of the parent enabling now done by clk_set_parent()
- Read the flags from the private clock
- Add CLK_SET_RATE_UNGATE support
- Treat an error pointer returned by clk_get_parent() as no parent
- Reword subject and commit message

 drivers/clk/clk-uclass.c | 49 +++++++++++++++++++++++++++++++++++++++-
 1 file changed, 48 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/clk-uclass.c b/drivers/clk/clk-uclass.c
index c503f6733907..4f7830a5c9c8 100644
--- a/drivers/clk/clk-uclass.c
+++ b/drivers/clk/clk-uclass.c
@@ -598,7 +598,9 @@ static void clk_clean_rate_cache(struct clk *clk)
 ulong clk_set_rate(struct clk *clk, ulong rate)
 {
 	const struct clk_ops *ops;
+	struct clk *pclk = NULL;
 	struct clk *clkp;
+	ulong ret;
 
 	debug("%s(clk=%p, rate=%lu)\n", __func__, clk, rate);
 	if (!clk_valid(clk))
@@ -625,13 +627,42 @@ ulong clk_set_rate(struct clk *clk, ulong rate)
 	/* Clean up cached rates for us and all child clocks */
 	clk_clean_rate_cache(clkp);
 
-	return ops->set_rate(clk, rate);
+	if (clkp->flags & CLK_SET_RATE_UNGATE) {
+		ret = clk_enable(clk);
+		if (ret)
+			return ret;
+	}
+
+	if (clkp->flags & CLK_OPS_PARENT_ENABLE) {
+		pclk = clk_get_parent(clk);
+		if (IS_ERR(pclk))
+			pclk = NULL;
+
+		if (pclk) {
+			ret = clk_enable(pclk);
+			if (ret)
+				goto out;
+		}
+	}
+
+	ret = ops->set_rate(clk, rate);
+
+	if (pclk)
+		clk_disable(pclk);
+
+out:
+	if (clkp->flags & CLK_SET_RATE_UNGATE)
+		clk_disable(clk);
+
+	return ret;
 }
 
 int clk_set_parent(struct clk *clk, struct clk *parent)
 {
 	const struct clk_ops *ops;
 	struct clk *old_parent = NULL;
+	struct clk *clkp;
+	bool parents_enable;
 	int ret;
 
 	debug("%s(clk=%p, parent=%p)\n", __func__, clk, parent);
@@ -642,6 +673,9 @@ int clk_set_parent(struct clk *clk, struct clk *parent)
 	if (!ops->set_parent)
 		return -ENOSYS;
 
+	clk_get_priv(clk, &clkp);
+	parents_enable = clkp->flags & CLK_OPS_PARENT_ENABLE;
+
 	if (CONFIG_IS_ENABLED(CLK_CCF)) {
 		old_parent = clk_get_parent(clk);
 		if (IS_ERR(old_parent))
@@ -656,10 +690,23 @@ int clk_set_parent(struct clk *clk, struct clk *parent)
 		}
 	}
 
+	/* Both the old and the new parent must be running while switching */
+	if (parents_enable) {
+		if (old_parent)
+			clk_enable(old_parent);
+		clk_enable(parent);
+	}
+
 	ret = ops->set_parent(clk, parent);
 	if (!ret && CONFIG_IS_ENABLED(CLK_CCF))
 		ret = device_reparent(clk->dev, parent->dev);
 
+	if (parents_enable) {
+		clk_disable(parent);
+		if (old_parent)
+			clk_disable(old_parent);
+	}
+
 	if (ret) {
 		if (clk->enable_count)
 			clk_disable(parent);
-- 
2.43.0

