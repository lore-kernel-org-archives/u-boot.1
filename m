Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A255606A325
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 20:24:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JXtrCF/c;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ss0EIzZA
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0D2B940DE6;
	Wed,  9 Dec 2026 20:24:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7vkKieiNxmYS; Wed,  9 Dec 2026 20:23:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7155C40D03
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796847831;
	b=iCf/ekBKm86QoNNsSOeKt/3+dN7WhH3TeAOfw05BrTIK9nGpJUjJjB41J5ck31vqNOwP
	 5Qkw9kck7mmXjZrh0up6DvleSdJv22hXu9h8KKG7RHoa17NlCB5Q8aN9Gyxmuc5XBAmZ4
	 HQ/YCH/W6BF44oIiPiJg1evG986S//2uHTUHGNh8bSY0lxFbjhLSfC6k1zZNri6cWmZ9f
	 sXqV7QUo+jPAVR6tBpDdIZprk8367HOA66rKUtCIAAnPMzGtSfRT1/t1Hxgz1Cf4qaT+4
	 svcN5PSTrCN7Cp1quUnw4al/cF5LjnRPzDhTkg01IKAnqgwkvNwFw7PwC4IjmcCT82Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796847831;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=88yVipPypsX8qTkXh7+fWe7PXi6JCCF5VA8wxNDMMuw=;
	b=lb1VC7YVHYhsg8vdJGXRe0RDS4Rjz/SBBH/LN9opPqESOmpHzcX7ak7UWJSfZzGxqSzP
	 v+64nu1IelaJ/dY7P7cZ+TWWQvzX6sD3BnLx8WD/XRs6jcGnwYAdYu25t4yDNpEN2UePX
	 sy4A3w6NtEsdXv85qAhet33xnM64gSsdKgpOaJ7zHnfJ8BAf2swb+Bjx0OUwESx0AKSTp
	 tq6bQqfH9rJ5kcC85uF7GYJZNzXY3vcEtt9ub2ErTL3WMDmpQtP8jgoMsUTdc70weOYgp
	 xBK0izn4DK/uf9pBbmKWknx89YSFSXkx91nwp5deh2mn+ij+zRXGDDTA99+J66b//Mg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796847831;
	bh=88yVipPypsX8qTkXh7+fWe7PXi6JCCF5VA8wxNDMMuw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JXtrCF/cyQtRnLHzhC7gpBWyyfI9tqOIvfUCiFF4+Nklm3pIhYZSUq6653jYrbwoH
	 kPywEFnCZXeMg2RBhIUGHr/xk2v55TS7YarJRCBnXmqZB3HgbGmSP622DFVHKiW5Er
	 YPtBp4tpYN8gGosKH7FTz4/AgdzAlk5oJ8C4mHKbtYzgTHpUl96nxkQsdcVK+odIaI
	 LbqEwpNmLHLsdqdY/pAldlogC5lQbsdhLth/nY9a6bDXjL46N2JAUCKdFT7APciUEf
	 qZOp4UtIaTjOiie9qqOl7VAsA9fAKcjGPtsEBD7qae1S98U4BhdvEWo6oB8VnDR3H/
	 9JOH2wNmyU6AA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7155C40D03;
	Wed,  9 Dec 2026 20:23:51 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4E00147A
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:23:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3FA8360DE2
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:23:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Cbhik-8Mvhqi for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 20:23:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4879A60E04
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=casey.connolly@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=Ss0EIzZA
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4879A60E04
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:23:40 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-48e47347279so798338f8f.1
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 12:23:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847819; x=1797452619;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=88yVipPypsX8qTkXh7+fWe7PXi6JCCF5VA8wxNDMMuw=;
 b=Ss0EIzZAW0IjpOUAP7daV0WY+2VGWBAVL0BI/peJPxJopjpTUMlXu7c63JzxzPI26w
 lOO3hjD2pYjeW2tMkAsCvGd3hUvBqRRV55x46kFUtevezfEyCZYs8B1HpgRNfbF+SMPr
 aNr0xxtntEnxnxlUl2qdbO2ZWe3jaQHfTEdBpEJh2v7AdjGhHpnEmbEwrRYVic+NoG96
 0T3XzYJaDPPYzO+XVT6Nf9sdsWXZ/Q32Ue0NMQpCuXkd6EHh1deqiFme5uajmqI53yLI
 xYyanONMLCD1fvqXS6uovOUhbrY3ROAcyzLB4m87fi3RTAitq4zLzyvQJCIu7HMe6X3V
 FY1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847819; x=1797452619;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=88yVipPypsX8qTkXh7+fWe7PXi6JCCF5VA8wxNDMMuw=;
 b=Xxg/o0DugYzj0buo1372uBiiGqdyWZFdC7jXG1cUj0dzJqce+Br0vbQytwph9Sscpw
 UClgxJIltUEcFFBv7Wv3Z6jkhXdmOqAK51v8Rz4zW+zPQjKjseYGKn4vuZ6yeCCGIPwv
 +gt8+txiUTT3PSy1f7MDNddN1QOMn0+inS/Ur/Dp9zYIKWXfIZ2xP7LH1VyOP6gSsjoj
 2RoYAIGNUFuUZVZEcCDLPn2BjOdW2xnkJz3IHyHGOP3bqCw1++HtoorjB9ew2+fBUCOF
 YEaGHSS8gBO0EUHKWMYA395SA8fM5DqAiRXxVVDlxeg1FXby+B26WLh2Qt3rQk9BR/iZ
 DgMQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGn/99zf7o13DXIzxppbcRNm3vOmJs34KgoC/jPfuDdVS4jvpC7SnlxvyEkHyqXdfQe+8XN8k4=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHBdZsTaKTg2aMzrSXgpjZwEQzLTF0mkHM/r5GBsS/2jnxCyvKj
 obtLYh4ijMBB8FpzBMigsTjhxhqOVjBWjwZrMxxcrS3fDI+lx/qHin3jtfrS463J+qc=
X-Gm-Gg: AZFdTZdlMtKNUDFpEpK4IuUDVYWLBcERBmEXUpfxmJOFLSDdTBAXxN6H9Cko/rGrAEP
 H9aIYo4JEHWDRggUC+mAD8LmffeqooptgjOfC4hXlaZqa/yVr2VK2Km+e1PrrWaQ5fiT4Mt45jS
 5Tb9t4OKv/519B0yoNLcNLr/ZzIRpMMAnDmePKQ3skbbEGfnDOUHvWXNcEXI/UJgNOdvFO3rFNX
 Xdyfjsvx0eHZJreY2B2c5pzL5o2f81UBiAAHQaa+CcfonufriTweVDmjgxVnTV6fPSCIRrTaZ4q
 II4psc+fXkv9r+0HehS7D2k7i69ayh5y39mx43RTwvIOOJO5kdSpnC38o6R94wAAgs5SwFQ8PhS
 bzt4SgKndRqnZm9Lb9wFUnqfamXe35CogVxN/7dZS71LulBMSJSvka8CNjNtMfH5xoErhvlAu/8
 s+RJ0bXgs3eYvr/Qsfdu58z5In2hcIYnGAFus/O2Jn4czhZylPphtRVF9R06LLqZwCC5UgFwg5t
 5saWbcmj9U6mlmp3U7nJFCmXHhxy42R6gFcj1PzgeckkWJpMDpHPMG8gwG0sYxdKhwl/KPq0oaY
 fJ7cROytsfIh9mo9rps0E5tu3dZ4o2QX2N9nbAuIQ+Jc/1o+1sytBXzO
X-Received: by 2002:a5d:5958:0:b0:48c:7386:af18 with SMTP id
 ffacd0b85a97d-4e03fc98d12mr5192628f8f.8.1796847819205; 
 Wed, 09 Dec 2026 12:23:39 -0800 (PST)
Received: from toyger.tail248178.ts.net
 ([2a0a:ef40:13a6:7601:aa3e:e0e0:c114:a058])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029007665sm8913786f8f.38.2026.12.09.12.23.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:23:37 -0800 (PST)
From: Casey Connolly <casey.connolly@linaro.org>
Date: Wed, 09 Dec 2026 20:23:19 +0000
Subject: [PATCH v3 11/11] clk: move clock flags to common clk-provider.h
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-casey-ccf-clk-prep-v3-11-ed8c4cf6fe1f@linaro.org>
References: <20261209-casey-ccf-clk-prep-v3-0-ed8c4cf6fe1f@linaro.org>
In-Reply-To: <20261209-casey-ccf-clk-prep-v3-0-ed8c4cf6fe1f@linaro.org>
To: Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 u-boot@lists.u-boot-project.org, u-boot-amlogic@groups.io, 
 u-boot-qcom@groups.io
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4185;
 i=casey.connolly@linaro.org; h=from:subject:message-id;
 bh=vIBs0CpGPSEoLClJEwVzKjFEEfJxr1Uo8+dNAZiKkdI=;
 b=owEBiQJ2/ZANAwAKAQWDMSsZX2S2AcsmYgBrGbi410yaQaZRc+veadfbOdRf1a9Yyc45LopR5
 tGXpFHvD5KJAk8EAAEKADkWIQS2UaFGPGq+0GkMVc0FgzErGV9ktgUCaxm4uBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwzLDIACgkQBYMxKxlfZLYpEg/+IB126HEECipIaU4Z2/xf3YaVniaatn1
 4+h5h+mpmkjGMJXEnMO/gkrQA26Cx68f4oOoyyQCwTo3Z3QqLo4MiMUxp3UOVgeTkTBe8FsoBIZ
 AJ0YbGdOQ66UdsXEZ+e3LJLkEcBChEJ/ClISjEXJyxRwNnzuIDIv+0lfCychh4aUuA3HtHiMKNL
 Mx4rC7aXT624PkOrxpjtZLz3URTQPCZK6u8CVIb43OvCh2Qp9ER7FFa4hBmXtUZv1B/FcU9THB7
 HhXVQevh33jJMxe8bJLxC85s5XiZ2hyIjvB1YlJOVvV6MJC4vFsXKiShDbFAGZsSDXyn+kHoITF
 ZN2i1q7iqERydmj1J3IHAvnjwgf2EjtV5nDhwtBuOs/TNOHzihwqIR3gmeqIxXZ4jb2cCGfeVcp
 ObdQrVLNT40YGUHHlPMYNfFf8JfdxdaGg/TQ0MXEzv8bCzGqatXi3nUR/ZWJLz+fOeX9vtBVnbV
 oYveb613rHIFsIoW3KQ/E647PcJcTfp2qe52wfa13y//TOa2esXSy2DRNXD0C/plvlAPzahJPQl
 X5rvXZ1UeOc7otLcHz/4AYaQBb8wtuhn6FaLKJZjUwsT2Ma59bXQfcqkc5qITrUpPeb5+ToXM8G
 MaV9togZ/lvbNijMrVj0erTvmX1BLPR9YLDJWOb80AVvG8vjsskE=
X-Developer-Key: i=casey.connolly@linaro.org; a=openpgp;
 fpr=83B24DA7FE145076BC38BB250CD904EB673A7C47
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

The CLK_* flags are the same as the ones in Linux, move them out to
clk-provider.h so we only keep a single copy ahead of the
per-implementation header and can ensure they stay in sync.

The uCCF copy also had CLK_IS_BASIC (BIT(5)), which doesn't exist in
Linux and isn't used anywhere in the tree, so drop it while we're here.

Signed-off-by: Casey Connolly <casey.connolly@linaro.org>
---
 include/linux/clk-provider-uccf.h | 24 ------------------------
 include/linux/clk-provider.h      | 27 +++++++++++++++++++++++++++
 2 files changed, 27 insertions(+), 24 deletions(-)

diff --git a/include/linux/clk-provider-uccf.h b/include/linux/clk-provider-uccf.h
index 739dd23ebea3..48fcb6e290ab 100644
--- a/include/linux/clk-provider-uccf.h
+++ b/include/linux/clk-provider-uccf.h
@@ -27,32 +27,8 @@ static inline void clk_dm(ulong id, struct clk *clk)
 	if (!IS_ERR(clk))
 		clk->id = CLK_ID(clk->dev, id);
 }
 
-/*
- * flags used across common struct clk.  these flags should only affect the
- * top-level framework.  custom flags for dealing with hardware specifics
- * belong in struct clk_foo
- *
- * Please update clk_flags[] in drivers/clk/clk.c when making changes here!
- */
-#define CLK_SET_RATE_GATE	BIT(0) /* must be gated across rate change */
-#define CLK_SET_PARENT_GATE	BIT(1) /* must be gated across re-parent */
-#define CLK_SET_RATE_PARENT	BIT(2) /* propagate rate change up one level */
-#define CLK_IGNORE_UNUSED	BIT(3) /* do not gate even if unused */
-				/* unused */
-#define CLK_IS_BASIC		BIT(5) /* Basic clk, can't do a to_clk_foo() */
-#define CLK_GET_RATE_NOCACHE	BIT(6) /* do not use the cached clk rate */
-#define CLK_SET_RATE_NO_REPARENT BIT(7) /* don't re-parent on rate change */
-#define CLK_GET_ACCURACY_NOCACHE BIT(8) /* do not use the cached clk accuracy */
-#define CLK_RECALC_NEW_RATES	BIT(9) /* recalc rates after notifications */
-#define CLK_SET_RATE_UNGATE	BIT(10) /* clock needs to run to set rate */
-#define CLK_IS_CRITICAL		BIT(11) /* do not gate, ever */
-/* parents need enable during gate/ungate, set rate and re-parent */
-#define CLK_OPS_PARENT_ENABLE	BIT(12)
-/* duty cycle call may be forwarded to the parent clock */
-#define CLK_DUTY_CYCLE_PARENT	BIT(13)
-
 #define CLK_MUX_INDEX_ONE		BIT(0)
 #define CLK_MUX_INDEX_BIT		BIT(1)
 #define CLK_MUX_HIWORD_MASK		BIT(2)
 #define CLK_MUX_READ_ONLY		BIT(3) /* mux can't be changed */
diff --git a/include/linux/clk-provider.h b/include/linux/clk-provider.h
index 5dadd0176276..45196ed5f015 100644
--- a/include/linux/clk-provider.h
+++ b/include/linux/clk-provider.h
@@ -8,8 +8,35 @@
  */
 #ifndef __LINUX_CLK_PROVIDER_H
 #define __LINUX_CLK_PROVIDER_H
 
+#include <linux/bitops.h>
+
+/*
+ * flags used across common struct clk.  these flags should only affect the
+ * top-level framework.  custom flags for dealing with hardware specifics
+ * belong in struct clk_foo
+ *
+ * These are the same as in Linux, keep them in sync when making changes
+ * here!
+ */
+#define CLK_SET_RATE_GATE	BIT(0) /* must be gated across rate change */
+#define CLK_SET_PARENT_GATE	BIT(1) /* must be gated across re-parent */
+#define CLK_SET_RATE_PARENT	BIT(2) /* propagate rate change up one level */
+#define CLK_IGNORE_UNUSED	BIT(3) /* do not gate even if unused */
+				/* unused */
+				/* unused */
+#define CLK_GET_RATE_NOCACHE	BIT(6) /* do not use the cached clk rate */
+#define CLK_SET_RATE_NO_REPARENT BIT(7) /* don't re-parent on rate change */
+#define CLK_GET_ACCURACY_NOCACHE BIT(8) /* do not use the cached clk accuracy */
+#define CLK_RECALC_NEW_RATES	BIT(9) /* recalc rates after notifications */
+#define CLK_SET_RATE_UNGATE	BIT(10) /* clock needs to run to set rate */
+#define CLK_IS_CRITICAL		BIT(11) /* do not gate, ever */
+/* parents need enable during gate/ungate, set rate and re-parent */
+#define CLK_OPS_PARENT_ENABLE	BIT(12)
+/* duty cycle call may be forwarded to the parent clock */
+#define CLK_DUTY_CYCLE_PARENT	BIT(13)
+
 /*
  * U-Boot: the provider API is implemented by the uccf (U-Boot CCF) header,
  * this wrapper keeps the Linux include path working.
  */

-- 
2.56.1

