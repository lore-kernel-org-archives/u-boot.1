Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ADCB606A680
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 20:23:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tSXzpUZF;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R4Jtep/f
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1250240DDB;
	Wed,  9 Dec 2026 20:23:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Kx0_qyn4Oit9; Wed,  9 Dec 2026 20:23:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6842440D75
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796847825;
	b=pPCYpG7emYBzonaYs5lDDUduScFjSMVcmqfmuOan/+1xb0nGRO4TXLtt9fRDFlzkqLv1
	 /n/THYur7MbbtQWDvlMs7FXsqQnRq7PWFvQ2UDpy/0Y8gBFu9sHVBvR7DlesNUfRw5noW
	 JflBwY3l+ebCDz4KMVtChrRdXSAGA4bskdJojQhcPZe85D/AYzK7M29kZPuxkBkT5OG0i
	 Nhs2EABy9YfGk5Iun2YEASk5xSHTY037PEn9Zm14pZKsZfcLwMmvnOaK5S8GCFx6SjDz1
	 9gV056wA+xKxyBvy7LUgYWpaBdnErfq/NwowAlrcg3bR1cqMZzcOI5001mX5s29LVzQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796847825;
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
	bh=RwdWdyyXGqS3qTZr2dNf9KdoU5qRKhdmeS3AMwmU2YY=;
	b=KqjFIvpFr3vai0wXCDzzwZHbRR6C5fmZwXQu4iOzwsV3LBkjvmmzWGYWWoni+gkXidtj
	 MZDgdiELpvX53JCRxL1PLowr41aelpUMDK4MmEx02lf6pOEmnSFzTJKIBT15KeD813/ef
	 Gt/zA1kl4Iurz6QeegveGvTVnbMMF8tDXLgYdAOvelAPKCJ75R68FikvaUxE8G1g1M2Bj
	 dru9ekRdez8/aIeAQe7O+5uWjrnxxpiP3sSe8toLXnS/g2YIWJATRtFdhfGCzmSwqDkBE
	 sYO3kXAOA57s5ZYLhVqdgAKsOKLvz2xupjDolk9NY+DhQyMjjO++53lZvpm2HWs6f0Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796847825;
	bh=RwdWdyyXGqS3qTZr2dNf9KdoU5qRKhdmeS3AMwmU2YY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tSXzpUZFfJ3NfUdaYKSbFS2us+rMeBd+Sq5TGwqKmp+C4UgqaQu3R4ZMmbFPGlmDE
	 8NyDm3lmUUcPYEZHe6dxJaOOUYMFGL3ZwmE4WBPS6exG9CvA42T3rAUqFQGsZBBVG0
	 u7PnKNZ0JNtdNMRHpIdz2fk2mpjmpkCIcTYthc767Ij8l0LzV2QgtDngT6FYwc5OMH
	 4yRamlbPGx8KYW0morCnvUfokH6QYg54CAM/S1j1vCh3uHDje1tDGkWicknfbSUWb0
	 ac1870HKCNZ1NG53skVv9d2WqTNvf3NeszT7hgXcZIo+MkPWgkQlzeB9qvW0Md3Zfu
	 QkKDkPZ+lGX/w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6842440D75;
	Wed,  9 Dec 2026 20:23:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A9E0747A
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:23:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8FAFA820CB
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:23:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ilPPMEOzCcge for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 20:23:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E98E0824DC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::436"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com;
 envelope-from=casey.connolly@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=R4Jtep/f
Received: from mail-wr1-x436.google.com (mail-wr1-x436.google.com
 [IPv6:2a00:1450:4864:20::436])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E98E0824DC
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:23:37 +0000 (UTC)
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-48e3b22e971so775016f8f.0
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 12:23:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847816; x=1797452616;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RwdWdyyXGqS3qTZr2dNf9KdoU5qRKhdmeS3AMwmU2YY=;
 b=R4Jtep/f7VjkD4mKqdm0SupK6geS3lQhoYU/0/mmrerKMc2DrM9bEtsDdzGEhfXQRC
 F3mK6R5dIjxSN3XqgaWlyvQRy6T4XCDFx98g50hvF69cWjDAAjbqlmgfCw+OLocvwKY/
 5VMoCaIEMy7wq3XkdP+3wKwpfhkrjPZVR2HtsS05j3Qx6s5JQe9CBB48Hd2hpZf2nUsa
 b2RMbo/E0E+Zx5DmehCLfyeO4NgSUt4lvIBawoSucgXXaHszxQdfvDOT9Og685AibTF8
 gzAX5CUBRQhYWxsCyg/CkVEcK0uhtn4xJ9VEp85srnWFeFY9pJWk7xMHRdhbV7noEU+K
 6xBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847816; x=1797452616;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=RwdWdyyXGqS3qTZr2dNf9KdoU5qRKhdmeS3AMwmU2YY=;
 b=XNRiND6UPW0qjVVlf0QcIGYKK8dA9OJ6CWzF1kAJlGKsTTiXKp1RzdJtLcRi/DCz3N
 3NBdH0M0xoxkZbqP1GjuAZ/pwJoJc5DzNvAP0Zo7+kAu7qaEofS/ehxyGKmsbGyZhSsF
 I6wW/lYHSNk0d1y0IwuAh+uJzbE8EqUOKF7CxX4MrxnP2k9w/eG17WbQJvKlsajpCYy9
 uvVwD5H7yPLaYZcnY4MEoa45hXLvxb365Yk9JwHy+Z6GCwllIZTzmJFlO7YE1UaK4IWE
 sdAQFb8zzEOlDhxb326vKa1+5VSiVi2lMsCvob+5F9qRYdc3NJ3jqC1WA1Ma/WSCo75I
 JDew==
X-Forwarded-Encrypted: i=1;
 AL+hErHOFfSwPht9fk/s2rwXuICFRanbfOL9hJYgK9+VoUEXhqHIUDrSu3ZEb+81BRqBN9AHlA7Z5NE=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uH6/zaFDa1ySUiUBqkMAYJ5U4yTu66YlMB0xCY//I0CtbPBIEpQ
 UeZ209Yx2oIiDZYkTDOzbvCMyFpi8PZkrkhzgoLxA83UmYripv3dTjt0ayRgJ6S/ftA=
X-Gm-Gg: AZFdTZftgMmFbehU4DQxzowsH9o1w03/Qf4IslBMwWiXCI6OiUzl5UgDNxyDyIWM28e
 D/JZony+8jH1Cn9HgjCtwIbWz3szhYCwr3xhXamwdZMWjI7V9nL9oImlp3j5WDi1wkUgL1AYag6
 3cVr2MsCV8Fxv1scXYcmHJELqMbAF4FuO0i3YUbFkOMrEUBh+k3sdn+DpXWRYdAbL0zom6OqT2b
 +kBzanHbT+3z/KNOYwLvjFUmIznwSKs6hjg48F2HQ6rGof+S+rbzbFcr0rKcEIoJDGGdQ5Yx6gV
 IVMze1FXsjQ/skFiNvy9bqXmXgmDT+LLPBEg/Bidi8WebHkw7vN8axcFXkeGL0OixD0svqDG6aW
 Y2iE9qSqB6bbma5AwtGKYnVFQ7GVNCHnvcThfGwEmTB4bZvVHzqvgSHxlMcjkhEBqcCbchV3kJ4
 o1aaHFQY1Md7N++dZwv0rTuqFUxJEHE7aVRGEY4Ybiq6brqp4qGANDXTJnBRkYx9Li7DUNB6DYi
 5hsj0phlE1SMan2IEDQ1qPkk5mCZnKnCVsq/9aAEBmgZjgr4Ncd3mYPExoWe9ilZN3VrMTZW6eb
 ii44pmo0RulTTGp1d5FyKc3dFaWL8kbqPFxD2NAfffV9Sgur7sTJM3pR
X-Received: by 2002:a05:6000:4b06:b0:4b7:75cf:37fc with SMTP id
 ffacd0b85a97d-4e047fedb77mr7604569f8f.52.1796847815806; 
 Wed, 09 Dec 2026 12:23:35 -0800 (PST)
Received: from toyger.tail248178.ts.net
 ([2a0a:ef40:13a6:7601:aa3e:e0e0:c114:a058])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029007665sm8913786f8f.38.2026.12.09.12.23.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:23:34 -0800 (PST)
From: Casey Connolly <casey.connolly@linaro.org>
Date: Wed, 09 Dec 2026 20:23:17 +0000
Subject: [PATCH v3 09/11] clk: add clk_prepare()/clk_unprepare() and
 helpers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-casey-ccf-clk-prep-v3-9-ed8c4cf6fe1f@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7188;
 i=casey.connolly@linaro.org; h=from:subject:message-id;
 bh=SU8y/gaseTiesRahjYwpJB/gHnKHYA5Ev5QQWRhmgXo=;
 b=owEBiQJ2/ZANAwAKAQWDMSsZX2S2AcsmYgBrGbi4Y7T2TGEIfIh53DxO2sHgVzckyiG5n8eFC
 8LIS/jmN1qJAk8EAAEKADkWIQS2UaFGPGq+0GkMVc0FgzErGV9ktgUCaxm4uBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwzLDIACgkQBYMxKxlfZLYAog//QRhkU7BUeEtvl6msI051AYsakOb0WKR
 i/LK2tIN0U1Waeqc90PxZItBL89H8Y+C8fy0uw8gjh3CbEjH0tzmfhj9QUzJ4mxacFrjWg0F0Xq
 OsUPeL9ZzoibRRARGtnM67b9oKyh5zO3Yys7XOQ30aD0Dxco6r/nxKSrdW0A1Tkq0M8meOvOzTJ
 BLmIFRwVNgJz1ngJ9y1s0CyesowevHxFZ+rvgxcRBlsDQjS3tjnyZqotyEJKUAYMbGNuX9Qc4F8
 gtWiXmU+JBJQuN2JDVJaC54ZWYtwu8iDAGxjl/i0lVv2gBEj4bL9I2C+QtQ+WLTX0QVXkNc5/fI
 KftdHPt4EMhJsocYrv7BIoEQ+R1Y1hVKmvuXSmwDWr0s7qgjPYctdK5VHsKDwHvAABGSZWklp7Z
 tsL+sYCuIuJqwQNW0DA3OtkafTqqFWD/1qWXOwabjsmSLURggUvWmVaOH7pS//L3nbN+1oKLzJy
 DauAEgaPw/mXVxc+8gtmUToba7ZJnhRZ1Un80DSu+M2GYwL047xk7FRIISNlLacEB9gGg/H5GU5
 3AnnaHQT+RHnNF/GYCv4DAK6tGbFSc2Bmypp4ZxiYn1DnrXPpldPpXvOuYJbE95KQZb+Gcr0icP
 bOoJKEqwi3pdag44fj5k9EqzmQhTJNC+48v0cN+AL1ogqrfvRK1A=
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Introduce clk_prepare() and clk_unprepare(), their bulk variants, and
the clk_prepare_enable()/clk_disable_unprepare() wrappers. The latter
replace the old macros that just called clk_enable()/clk_disable().

For UCLASS_CLK the prepare/unprepare functions are no-ops, but this lets
drivers shared with Linux use the Linux API, and they will do real work
with the full CCF. The bulk variants are implemented in clk-common.c.
Like Linux's clk_bulk_prepare(), clk_prepare_bulk() undoes the clocks it
already prepared on failure, and clk_prepare_enable() unprepares if
clk_enable() fails. clk_disable_unprepare() always unprepares, even if
clk_disable() fails, since U-Boot providers often return -ENOSYS.

Stubs are provided for !CONFIG_CLK.

Signed-off-by: Casey Connolly <casey.connolly@linaro.org>
---
 drivers/clk/clk-common.c |  29 +++++++++
 drivers/clk/clk-uclass.c |   9 +++
 include/clk.h            | 152 ++++++++++++++++++++++++++++++++++++++++++++++-
 3 files changed, 187 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/clk-common.c b/drivers/clk/clk-common.c
index fe0003ed10d4..551c46745af0 100644
--- a/drivers/clk/clk-common.c
+++ b/drivers/clk/clk-common.c
@@ -167,8 +167,37 @@ struct clk *devm_clk_get(struct udevice *dev, const char *id)
 
 	return clk;
 }
 
+int clk_prepare_bulk(struct clk_bulk *bulk)
+{
+	int i, ret;
+
+	for (i = 0; i < bulk->count; i++) {
+		ret = clk_prepare(&bulk->clks[i]);
+		if (ret < 0 && ret != -ENOSYS)
+			goto err;
+	}
+
+	return 0;
+
+err:
+	while (--i >= 0)
+		clk_unprepare(&bulk->clks[i]);
+
+	return ret;
+}
+
+int clk_unprepare_bulk(struct clk_bulk *bulk)
+{
+	int i;
+
+	for (i = 0; i < bulk->count; i++)
+		clk_unprepare(&bulk->clks[i]);
+
+	return 0;
+}
+
 int clk_enable_bulk(struct clk_bulk *bulk)
 {
 	int i, ret;
 
diff --git a/drivers/clk/clk-uclass.c b/drivers/clk/clk-uclass.c
index 41b7562e731c..b7f8ffd6811d 100644
--- a/drivers/clk/clk-uclass.c
+++ b/drivers/clk/clk-uclass.c
@@ -683,8 +683,17 @@ bool clk_is_match(const struct clk *p, const struct clk *q)
 
 	return false;
 }
 
+int clk_prepare(struct clk *clk)
+{
+	return 0;
+}
+
+void clk_unprepare(struct clk *clk)
+{
+}
+
 int clk_uclass_post_probe(struct udevice *dev)
 {
 	/*
 	 * when a clock provider is probed. Call clk_set_defaults()
diff --git a/include/clk.h b/include/clk.h
index 683865ba9d1b..a4057c6a07f2 100644
--- a/include/clk.h
+++ b/include/clk.h
@@ -514,8 +514,52 @@ long clk_set_rate(struct clk *clk, ulong rate);
  * Return: new rate, or -ve error code.
  */
 int clk_set_parent(struct clk *clk, struct clk *parent);
 
+/**
+ * clk_prepare() - Prepare a clock for use.
+ * @clk:	A clock struct that was previously successfully requested by
+ *		clk_request/get_by_*().
+ *
+ * This prepares the clock source for use. It must be called before
+ * clk_enable() for clocks that need it (e.g. to wait for a PLL to lock).
+ * Each call must be balanced by a call to clk_unprepare().
+ *
+ * U-Boot: this is a no-op for UCLASS_CLK clocks.
+ *
+ * Return: zero on success, or -ve error code.
+ */
+int clk_prepare(struct clk *clk);
+
+/**
+ * clk_prepare_bulk() - Prepare all clocks in a bulk.
+ * @clks:	A clock bulk struct that was previously successfully filled
+ *		by clk_get_bulk().
+ *
+ * Return: zero on success, or -ve error code.
+ */
+int clk_prepare_bulk(struct clk_bulk *clks);
+
+/**
+ * clk_unprepare() - Undo the preparation of a clock.
+ * @clk:	A clock struct that was previously successfully prepared by
+ *		clk_prepare().
+ *
+ * The caller must balance the number of prepare and unprepare calls.
+ *
+ * U-Boot: this is a no-op for UCLASS_CLK clocks.
+ */
+void clk_unprepare(struct clk *clk);
+
+/**
+ * clk_unprepare_bulk() - Undo the preparation of all clocks in a bulk.
+ * @clks:	A clock bulk struct that was previously successfully prepared
+ *		by clk_prepare_bulk().
+ *
+ * Return: zero on success, or -ve error code.
+ */
+int clk_unprepare_bulk(struct clk_bulk *clks);
+
 /**
  * clk_enable() - Enable (turn on) a clock.
  * @clk:	A clock struct that was previously successfully requested by
  *		clk_request/get_by_*().
@@ -665,10 +709,115 @@ static inline bool clk_dev_binded(struct clk *clk)
 static inline ulong clk_get_id(const struct clk *clk)
 {
 	return 0;
 }
+
+static inline int clk_prepare(struct clk *clk)
+{
+	return 0;
+}
+
+static inline int clk_prepare_bulk(struct clk_bulk *bulk)
+{
+	return 0;
+}
+
+static inline void clk_unprepare(struct clk *clk)
+{
+}
+
+static inline int clk_unprepare_bulk(struct clk_bulk *bulk)
+{
+	return 0;
+}
 #endif /* CONFIG_IS_ENABLED(CLK) */
 
+/**
+ * clk_prepare_enable() - Prepare and enable a clock.
+ * @clk:	A clock struct that was previously successfully requested by
+ *		clk_request/get_by_*().
+ *
+ * This is the preferred way for drivers to turn a clock on. On failure
+ * the clock is left unprepared.
+ *
+ * Return: zero on success, or -ve error code.
+ */
+static inline int clk_prepare_enable(struct clk *clk)
+{
+	int ret;
+
+	ret = clk_prepare(clk);
+	if (ret)
+		return ret;
+
+	ret = clk_enable(clk);
+	if (ret)
+		clk_unprepare(clk);
+
+	return ret;
+}
+
+/**
+ * clk_disable_unprepare() - Disable and unprepare a clock.
+ * @clk:	A clock struct that was previously successfully enabled by
+ *		clk_prepare_enable().
+ *
+ * The clock is always unprepared, even if disabling it failed.
+ *
+ * Return: result of clk_disable(): zero on success, or -ve error code.
+ */
+static inline int clk_disable_unprepare(struct clk *clk)
+{
+	int ret;
+
+	ret = clk_disable(clk);
+	clk_unprepare(clk);
+
+	return ret;
+}
+
+/**
+ * clk_prepare_enable_bulk() - Prepare and enable all clocks in a bulk.
+ * @clks:	A clock bulk struct that was previously successfully filled
+ *		by clk_get_bulk().
+ *
+ * On failure the clocks are left unprepared (but clocks enabled before
+ * the failing one are not disabled, as for clk_enable_bulk()).
+ *
+ * Return: zero on success, or -ve error code.
+ */
+static inline int clk_prepare_enable_bulk(struct clk_bulk *clks)
+{
+	int ret;
+
+	ret = clk_prepare_bulk(clks);
+	if (ret)
+		return ret;
+
+	ret = clk_enable_bulk(clks);
+	if (ret)
+		clk_unprepare_bulk(clks);
+
+	return ret;
+}
+
+/**
+ * clk_disable_unprepare_bulk() - Disable and unprepare all clocks in a bulk.
+ * @clks:	A clock bulk struct that was previously successfully enabled
+ *		by clk_prepare_enable_bulk().
+ *
+ * Return: zero on success, or the first -ve error code.
+ */
+static inline int clk_disable_unprepare_bulk(struct clk_bulk *clks)
+{
+	int ret, uret;
+
+	ret = clk_disable_bulk(clks);
+	uret = clk_unprepare_bulk(clks);
+
+	return ret ? ret : uret;
+}
+
 /**
  * clk_valid() - check if clk is valid
  * @clk:	the clock to check
  *
@@ -679,7 +828,4 @@ static inline bool clk_valid(struct clk *clk)
 	return clk && !!clk->dev;
 }
 
 #endif
-
-#define clk_prepare_enable(clk) clk_enable(clk)
-#define clk_disable_unprepare(clk) clk_disable(clk)

-- 
2.56.1

