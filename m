Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FCA9606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BFpUbPYd;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=gYsR7LB/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F29EF406D4;
	Mon,  7 Dec 2026 16:54:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FkKOPr458JNm; Mon,  7 Dec 2026 16:54:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3DCE3406D6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796662442;
	b=NBi+6uWwGmaHe8OnPdtojJqhwiysH+zVTglWBP6KGDBpWNta+xRCzR8Tp1AzkwvlLkiK
	 Nqvg8JVS3PivB49odNiwjmHn+B7HI+UgUDj4kREv0HdGeABnDBHhn3a32AEnon6jzHbPd
	 LjIMNDdW1Ue6Yp0zQeoKHPDmTnAEuV/yEsfR6+hdZTBJ/nK2btq9JkUuI3NX2A9xilSvE
	 d82wRjsXgz6yxI0IuEvORCM+EkRRbIxv01spipy4gA3+s5V8v8i2POG5xiaH+3jH4uPX4
	 AtkhfrzsjBBqVpXv87WbcZf/mCQWiSn/nSbflNAzWOXbnXUcvBO8p50v426Q7qHxcEA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796662442;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=HbL0J8hDGXnm3lfBzl2zymQ/4G/SEWpZuraMOylyyyg=;
	b=XGwVQtTSq9U4PpNCkyPbaNNrgDMR8wuRSY9hv3jeeequFBPnOJEdVGW92rS5c9/KQ63e
	 3NKduA5OI3ZLRLdk/qFRkVSnrttzd2qHTnECX+tKYRhSxc80zqFG5TjgEEwE+RI0DyxDF
	 K4EeuqwqCZH9A2msU1BLZ+XicqNB55fG4kl1noYgkFeJQCfpLraWnnL5wDZjapkaRegrt
	 ZQGTkbttg7xkopj3BhFUzte97+aYYPQ/PDqFi9WhnHAryE8IvrZ8DtFPOYWXL4WuQeR8q
	 fB0Tx46jowjFoDVPUiJJkUZaSas+gfzT+oqs2ffOvdk+JhJ49noy4W3C6FgA5dr1qaQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796662442;
	bh=HbL0J8hDGXnm3lfBzl2zymQ/4G/SEWpZuraMOylyyyg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BFpUbPYdZ1vDfNRAGmCC0Sv7VGnAbVOZNmQRjedQvGdDrjhs3BNtN5dfsKM3XB0z5
	 aHU08ck22DgExi+/Onwm89EsId5NugwDmYPMWhMEGAtdmMOSBSpdAJVcskr/qGvHx+
	 MaoL+VKuMYkJnyfF6XWQOBGavNV+YucKXsLswfq/JmjShUf8jaYrlcCmyEPZErmYre
	 Xx5zykSzEiSvnzhQxpi0B1lH3kk/r4dh0w3ax40RrRu22Ua6Rwtk6/kxasKlF+Phue
	 xyklejRiioCN2r79aR7b8xmhfLrNDin9WDaXEg+G6U7VFGBnNfVPWopDt6r/wFz6vq
	 6ZjtNrPOJpSGA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3DCE3406D6;
	Mon,  7 Dec 2026 16:54:02 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 90A232A8
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:53:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8DBFA606F0
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:53:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oOS3o0MBkeQ6 for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:53:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7A19E605DB
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::430"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=gYsR7LB/
Received: from mail-wr1-x430.google.com (mail-wr1-x430.google.com
 [IPv6:2a00:1450:4864:20::430])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7A19E605DB
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:53:57 +0000 (UTC)
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-48e47347279so2613254f8f.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:53:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796662436; x=1797267236;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HbL0J8hDGXnm3lfBzl2zymQ/4G/SEWpZuraMOylyyyg=;
 b=gYsR7LB/iQnZioHpZUYx2PwueRCyo+2Wre/lqNT0H0lipJRTJNYlB66KZVwdLjYxnk
 2T7oB27YFnViJN8ZLpj0ntOGN797QoDyr9O4RPvrsmVQwWPz1FZlMFOmjNVcyNwFPZlP
 elProE/wq4SHgi8bnIBNN29ppAF3XXOJaRjXs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796662436; x=1797267236;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=HbL0J8hDGXnm3lfBzl2zymQ/4G/SEWpZuraMOylyyyg=;
 b=J/oTXRJxuZjgOykzBYfaW9Xfu+YanSPeS1LlMMVBcgMGluLGzgYXXCAEzjojKchEYt
 iynSscPe854+58NbxfypK5ZSirmJGVlmlwpsRIkU/bB3mcLhSIWryQqNeOLeNagYVRI/
 mMIYy1XqL4vzWubqH8a180nCSrEzSoF2mIA75hB8prtHJkV+1Zgzn+O6NAXYoSkNfney
 cY9ERxlU2VUV9m2FrLA7p1v9Gyx2HodY92I3/1XGpI7byI5qe4wgklUKJ3r35OnrYSqs
 X8kXVVoxJHa4rfJRFmUYQxsrLzqVhf3ENZQOy1NnuDlU6bSphrZHXOwrCBa9txqkVH8C
 9kIg==
X-Gm-Message-State: AB4q+uGF5K6wyad7trt0HMMv5cu+NOL8erwyyqWTPmls+iztZ2CFiXFd
 1o3QMi5cWmMRvXGFoGSKmkDIvRP8QBrLANZg+hDNpHZ+Mcy8BZM7yKKC0bMgmRr/3TQMSN9zntw
 fIfXn
X-Gm-Gg: AZFdTZdwKlMpn10k8JX/o7/jSyHZ9/k66817POEb2IU1FAHAdVlhknTo18pmFU9ruJ/
 ewJ1XFn7puaIETV4AdPvduNJW0f+B5FaG4oMIpRKdZTnIeYpWgasTkzMYbNaIMsRobrg3HhaKix
 YirdfswptkrMGq7Vu7SxDOKcCoO8dVbGQXrcgYaT/zI8QumD6h6xxZJz7F1yXp/Y1xcSc8YbdFg
 b3Q6DUNYgtkmeEui1V54KOGJFhMzCespZGDNzsjebo08f9bzYkY4PGgWEwr7ijQC3zdGJvyILt3
 RjF6V9H955YAcXh38iX7bRsLgZRfw2w5IniKYQC7673WP3VeOmSJtI/poK3kU4dEXUk2vr9oJZu
 gfcjPX87LQUkQZaSQN+hTF3Z/t7ctALGaR/uRc9R/tD100fVqURrICckP3iOuGAloK2wG77sOQa
 mazOF0wFTnBIlqJfcBOvkjRCWKhPSn7WsqismOpf1IsIiClzfALpPHZpRW1SlPXPG0uuT/66KV3
 yeRKvRDiJQ13PbkMwZMekuDCNH84rzVljfVdzNFW+VM6uLHcZ1DWzR8kvRiXehtv6s3H2XPkuwk
 ygzpbOtAtkMsDxtt8fYFB1Hf3chrVPSo7QanKr2WCpVgCWiRqsJq5bMClLmyV35YuDwowDUuwHc
 ThhNxvLvK4S8kn5z+5DIpe/js+xvKuN+0vPelUv1Rl9/qRDGxCitkUt35hW7HDFD5BpPZpsc0KQ
 CCOwSLQ8yuSD6OA5gGEFB1mpFt8Q==
X-Received: by 2002:adf:e010:0:10b0:4a8:a1fe:ea94 with SMTP id
 ffacd0b85a97d-4d1e291e10amr16459344f8f.3.1796662436289; 
 Mon, 07 Dec 2026 08:53:56 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8d22sm27042232f8f.39.2026.12.07.08.53.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:53:55 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: Peng Fan <peng.fan@nxp.com>, Fabio Estevam <festevam@gmail.com>,
 michael@amarulasolutions.com, simon.holesch@bshg.com,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Lukasz Majewski <lukma@nabladev.com>,
 Maksim Kiselev <bigunclemax@gmail.com>,
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v4 2/6] clk: clk-uclass: fix parent reference counting in
 clk_set_parent()
Date: Mon,  7 Dec 2026 17:53:38 +0100
Message-ID: <20261207165350.1402014-3-dario.binacchi@amarulasolutions.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

clk_set_parent() enables the new parent only if the clock is enabled,
but on failure it disables it unconditionally, dropping a reference it
never took. On success, it never releases the reference the clock holds
on its old parent, which then keeps running forever.

Disable the new parent on failure only if it was enabled, and release
the old parent once the clock has moved away from it, as Linux does in
__clk_set_parent_after().

Fixes: ac30d90f3367 ("clk: Ensure the parent clocks are enabled while reparenting")
Fixes: b493db39ea7f ("clk: Only enable the parent clock if the clock was enabled before reparenting")
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

(no changes since v2)

Changes in v2:
- Add patch

 drivers/clk/clk-uclass.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/drivers/clk/clk-uclass.c b/drivers/clk/clk-uclass.c
index 0069ce9a8875..c503f6733907 100644
--- a/drivers/clk/clk-uclass.c
+++ b/drivers/clk/clk-uclass.c
@@ -631,6 +631,7 @@ ulong clk_set_rate(struct clk *clk, ulong rate)
 int clk_set_parent(struct clk *clk, struct clk *parent)
 {
 	const struct clk_ops *ops;
+	struct clk *old_parent = NULL;
 	int ret;
 
 	debug("%s(clk=%p, parent=%p)\n", __func__, clk, parent);
@@ -641,6 +642,12 @@ int clk_set_parent(struct clk *clk, struct clk *parent)
 	if (!ops->set_parent)
 		return -ENOSYS;
 
+	if (CONFIG_IS_ENABLED(CLK_CCF)) {
+		old_parent = clk_get_parent(clk);
+		if (IS_ERR(old_parent))
+			old_parent = NULL;
+	}
+
 	if (clk->enable_count) {
 		ret = clk_enable(parent);
 		if (ret && ret != -ENOSYS) {
@@ -650,18 +657,18 @@ int clk_set_parent(struct clk *clk, struct clk *parent)
 	}
 
 	ret = ops->set_parent(clk, parent);
+	if (!ret && CONFIG_IS_ENABLED(CLK_CCF))
+		ret = device_reparent(clk->dev, parent->dev);
+
 	if (ret) {
-		clk_disable(parent);
+		if (clk->enable_count)
+			clk_disable(parent);
 		return ret;
 	}
 
-	if (CONFIG_IS_ENABLED(CLK_CCF)) {
-		ret = device_reparent(clk->dev, parent->dev);
-		if (ret) {
-			clk_disable(parent);
-			return ret;
-		}
-	}
+	/* The clock no longer keeps its old parent running */
+	if (clk->enable_count && old_parent)
+		clk_disable(old_parent);
 
 	return 0;
 }
-- 
2.43.0

