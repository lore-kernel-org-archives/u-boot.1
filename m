Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F366606A32D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 20:23:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mq21YySL;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uwc3VvDr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6BFD5820C5;
	Wed,  9 Dec 2026 20:23:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J3QiBHpkedLe; Wed,  9 Dec 2026 20:23:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A4B7F820BD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796847810;
	b=eZhLTbJTJAu6glWWAV+wGlaWXg9PWOF7RWjuldEGHQ+S4lGoZ9ufCaEfAQ1cjwYOO3GM
	 2EFDL02CclLkrauf/ilH4b4MFY0j9emPTtaZmxpudONz2Z04WkwDHR5s4z1aBc4L8MRMh
	 BmWtR0JtSmPWLTRbdmIpJ8yeI7caLb7fP5+s9vpbv1vLIQMipSFtorYwa/zQWBmZDV4hT
	 AYK65yY1LorQE/F7L7VapjzUWva80HBl0g0PEHVqmOMgoahnvGaM58OGQWOutZtkPEzYP
	 4tF3aTEg6x29Hq0to2JO4cwAhdj4rx9rr87ziRO3CbaYbfTwFzn65W7vObOSCIbbQZQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796847810;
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
	bh=ywTFz/RZ6Aqfd6h8coryYpeswreuV27y+E7S1t0Cr7g=;
	b=fRly4cM3kdhH47GndyUVf5jEpH0P+9r5t/QT4ka4EusA0helMfDjCJ6RHSDdHtCee0jI
	 ARkSHBVnWDjiUxAa7jwpT61IItGMK/eG8vcrBc2OfWkWRzwFmz1cfx+8BrH/qD5DO0XxR
	 E/cB7OJ0I7sO4mNdb1Vw4HGlGwgUVs8ShAV6LT7Vbac9lKqfqCpf3kMLkXTNyX/3m6nU5
	 xfszwxJ9t3B9ERMEqnxqTDdFFwHGiA8NV8ynNX4QfjFLitn7CJNrSoRq3dmQBpb42zeLI
	 WFlBD2050hD4OJU1L9F0uKJLfqFxKRIywxkNzcIcTRRkiz9z8m0aPtiGDN0BBc2v11A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796847810;
	bh=ywTFz/RZ6Aqfd6h8coryYpeswreuV27y+E7S1t0Cr7g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mq21YySLM75q4fBX79BxDq+eIOot1/Y9ynDlkl0sd0gdJI6QgAwKmiiW+I3lpPEjw
	 WmQFVT53SuxT3Ys9FGhIx8W8gq2bK64g6/STKkoebHdUeb/zm7GdJ+32veaX1m9p2A
	 uUF3dgM8A4GsxF20dKP8EjcVNtuDu0g4o5G/5ejpfmAovzjZRJLoDHORVYkSgLMbAf
	 oUkVX10+xuo88rW92xtdhsK93nF8s0qmE8PrHAFh4l+WkIhee1pv6eWA/3lVGy42nU
	 ba6iDs69az37gWZHC8Hlq94zmjoIJJPZ+zZF5+MK21gYNmNn4Z8hF0DrvHTvjlLMX9
	 /Am+WOgvc035g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A4B7F820BD;
	Wed,  9 Dec 2026 20:23:30 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 51B8A47A
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:23:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3D38E60DCA
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:23:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id APRK9XQxlYVl for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 20:23:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3FC5960DC0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=casey.connolly@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=uwc3VvDr
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3FC5960DC0
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:23:27 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-490c3ae81d3so807140f8f.2
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 12:23:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847805; x=1797452605;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ywTFz/RZ6Aqfd6h8coryYpeswreuV27y+E7S1t0Cr7g=;
 b=uwc3VvDrSQ+XZi58GdF1fw941G1nT9bZtDNsZhjmsi4P/q3GcuKn8ieOXwAtepUiL2
 eteYEjQKHuzAZ2H8iLqVCtCrDXzgrFihf+Se+3sm++KNpabfCDlISQlZ7SLqev/CpxJu
 zrHCPxaPenmEMQbBiXIYGVE3NQ1OkA+ccwbk7gfHVDS+duChAc8yOvcVWIZ0k0D/XmrS
 8zAGhHe3qq13UyZ0T1Uxlf28oe8VUzyPiCrhlpMdGj5bMg1TLy92BUk2LMK7d4311I1r
 9llvc5hsXkpabea3hp+gO1Ji57xyuON+QViJDn0deuV8MGaXDfT90tdN02t2NYEUMoJj
 Sr7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847805; x=1797452605;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ywTFz/RZ6Aqfd6h8coryYpeswreuV27y+E7S1t0Cr7g=;
 b=UfX/gvcphqMJym3YlaP12yuJzdYAvV1OaJmGDU+U1a7X4gppJIwbcJroxo2TSIa2OD
 9/OXm2X0YnkPv7bnt0XGEOrTrAgl2R4ZZ5YOlpNJVHitOdDrpCUtEGO2hNr4rxml1bdp
 t4jPBKsEmPnqKgWOSzAOeJ7aTst/2F+GA2m5Nm0C4maxv+/BZzz+8gHXLKe/h/UI3EUm
 FaarHKZOCfT2JoI6PQmX9040eFQUKOAqB7qaBFLROqdNKsGNdzQqEC49cnJ/16xJcuy4
 y0x+YWWOPH4sh9DxPpU919AzgCrlVC9iMpXyEZtsWPlRuYpgMuyWTq6kASCiUkoQmoQO
 /XjA==
X-Forwarded-Encrypted: i=1;
 AL+hErHrWFQDqbsD7UHfLlvzOfRZNC3ZbHXzxve9KMXXJuUm46mhu0P0KrvLBgBeVeQOyUg8yBYc8pY=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uH/z6TMIZluY14akat9w91JEUbCSRpEl52MtmlLld1jlAdFCmWV
 nEzKH8uEDNkzrdhkPTlftxK+iQOJofv3NcE47NOVkARm/UHtAWrs78vc3R4bNA0wrVI=
X-Gm-Gg: AZFdTZewtXq69aEg2vsH54fxrv+J9UTnEDGzDgHTsMcUCbbfItUcAp6YyAvwUiqpz/F
 jm9bWcTWrIq+41W8NxrpbOvADAXZr15Wm6/g19LZctLq5ulMDyZ0zRyAGHBMw+ruFgwZIwPgpQM
 aLgO57cSWSQfhD0re69qBt3lYZ03Oq41Y2rk6QfMuHTjb/yu0ejI5JjFv0SeH3oy8Pdh3BtlMXZ
 KwfOshOKb7Mv2a0moLrkcK+1m8BlagTNdyz1+tG1bNvVtI1aiTGdW5iMQqI5BGDvOAZflNzK3rD
 9XJCwjFprmz2UGgjrJoZsT6d0O8G5uxCw3q6bx/iVPjyAIlZetMf1zxOiwOP8C623XdwUoo4sju
 tPJelWAgKfRga3A9FAI+7StQ59SUQ/PVCqcb4SSCYpel56ID/qVUXX19fsvwO78k6Ijelxw4lQx
 pKa2hvFUeMpeK3/2lzcMMVpzOhLkZdHithV5/4cak9KKY4V0N3fAshS4PG+Bm2WOAQM/AhOr5rN
 GWMrZe7J3WFpQVOZLO5qGGPPwCU5ptKr6+cuBaKr3COzOdSPilyjEriOpvEmVxKyt2/YEqoGozU
 KcQwshI/odjI4lA8+i1kn67VYbvFINskVPHVP9fb2z68VJmcN8+PJvN0
X-Received: by 2002:adf:fe4e:0:b0:4a8:5a5b:3b7d with SMTP id
 ffacd0b85a97d-4e04b4a3284mr5650426f8f.56.1796847805487; 
 Wed, 09 Dec 2026 12:23:25 -0800 (PST)
Received: from toyger.tail248178.ts.net
 ([2a0a:ef40:13a6:7601:aa3e:e0e0:c114:a058])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029007665sm8913786f8f.38.2026.12.09.12.23.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:23:24 -0800 (PST)
From: Casey Connolly <casey.connolly@linaro.org>
Date: Wed, 09 Dec 2026 20:23:11 +0000
Subject: [PATCH v3 03/11] clk: sandbox: return the new rate from set_rate
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-casey-ccf-clk-prep-v3-3-ed8c4cf6fe1f@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2898;
 i=casey.connolly@linaro.org; h=from:subject:message-id;
 bh=gXMY+eA03Ji9b/NfuBM5+VCvlb9IJqLSeKqDQRJvW6I=;
 b=owEBiQJ2/ZANAwAKAQWDMSsZX2S2AcsmYgBrGbi3d0laV5vGa334nusTSQKBlABTQPBYqapCP
 yZnMf9hRvuJAk8EAAEKADkWIQS2UaFGPGq+0GkMVc0FgzErGV9ktgUCaxm4txsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwzLDIACgkQBYMxKxlfZLY56xAAgl9laIezl+x8URBBGUGLAkgxDlH7ZkU
 6EvYHgSrIdjSZ3fYLyoNn+XxuekegMsEpqr2tmjtjL6aVb3Wgu9hptKKmELvuA7fn6maLEUvJpP
 DaHi7XErBDj0ERdplKgMlURW2Lx2OunfnftEAQ15SedCQB7C09uLZFPhToDDGU7B0CO1CrZpK4C
 6pW85iEj0K4F/3uYLJYBLtXW4SD/t5wzQDur0wNY81DX9jTU80yoWU2QDvsKbFcchrkmq57Ph2e
 4kNwtDSYbJPOFLvAbb/J62B/F+5XbSQcjp17aM0EWppVEPYPlT4wV+jsbh/aa4KANPZZ2Ok/I3y
 VvADofeN7ozX1SpMYUIZuhTh80t8L253IIakAQ5GTuGmPE95eSI3zJ2YDe+GOGJcv2MXZrHZ3xW
 EyfF5A8nn5iF3bnOsbc0D+lKyN6q4SFAC7FMR8eHuwYl+eFF+jz9cU0Eim1l17neINXpGEBll41
 QIOa5bhizNy+C0+DgSABZH5F3Xr3NMJyIXqg85v7BRQ79128jTBfmKBIYNEEKOM1A5ajpk3uPpy
 HQYVUYcqLKA7p8bpDPBMTJGK9gJ6MRI/JbcgE65MGbbNwGwRrxMSzRnP6YLD+GiPHcNV1n7Gvwt
 I6E7n7QGfpgJWroutCf0y35mrQOzt5rsQGY03NNwFkolZk82EyTA=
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

The clk_set_rate() tests erroneously expect the sandbox clock driver's
set_rate op to return the old clock rate, this doesn't match the
documentation nor any real implementations or users. Adjust the driver
to return the new rate instead and fix up the test expectations.

Signed-off-by: Casey Connolly <casey.connolly@linaro.org>
---
 drivers/clk/clk_sandbox.c |  4 +---
 test/dm/clk.c             | 24 ++++++++++++------------
 2 files changed, 13 insertions(+), 15 deletions(-)

diff --git a/drivers/clk/clk_sandbox.c b/drivers/clk/clk_sandbox.c
index ee91970a6937..461cf10bc969 100644
--- a/drivers/clk/clk_sandbox.c
+++ b/drivers/clk/clk_sandbox.c
@@ -43,9 +43,8 @@ static ulong sandbox_clk_round_rate(struct clk *clk, ulong rate)
 
 static long sandbox_clk_set_rate(struct clk *clk, ulong rate)
 {
 	struct sandbox_clk_priv *priv = dev_get_priv(clk->dev);
-	ulong old_rate;
 	ulong id = clk_get_id(clk);
 
 	if (!priv->probed)
 		return -ENODEV;
@@ -55,12 +54,11 @@ static long sandbox_clk_set_rate(struct clk *clk, ulong rate)
 
 	if (!rate)
 		return -EINVAL;
 
-	old_rate = priv->rate[id];
 	priv->rate[id] = rate;
 
-	return old_rate;
+	return rate;
 }
 
 static int sandbox_clk_enable(struct clk *clk)
 {
diff --git a/test/dm/clk.c b/test/dm/clk.c
index 790968e64774..760126157ee7 100644
--- a/test/dm/clk.c
+++ b/test/dm/clk.c
@@ -99,26 +99,26 @@ static int dm_test_clk(struct unit_test_state *uts)
 	ut_assert(IS_ERR_VALUE(rate));
 	rate = sandbox_clk_test_get_rate(dev_test, SANDBOX_CLK_TEST_ID_FIXED);
 	ut_asserteq(1234, rate);
 
-	ut_asserteq(0, sandbox_clk_test_set_rate(dev_test,
-						 SANDBOX_CLK_TEST_ID_SPI,
-						 1000));
-	ut_asserteq(0, sandbox_clk_test_set_rate(dev_test,
-						 SANDBOX_CLK_TEST_ID_I2C,
-						 2000));
+	ut_asserteq(1000, sandbox_clk_test_set_rate(dev_test,
+						    SANDBOX_CLK_TEST_ID_SPI,
+						    1000));
+	ut_asserteq(2000, sandbox_clk_test_set_rate(dev_test,
+						    SANDBOX_CLK_TEST_ID_I2C,
+						    2000));
 
 	ut_asserteq(1000, sandbox_clk_test_get_rate(dev_test,
 						    SANDBOX_CLK_TEST_ID_SPI));
 	ut_asserteq(2000, sandbox_clk_test_get_rate(dev_test,
 						    SANDBOX_CLK_TEST_ID_I2C));
 
-	ut_asserteq(1000, sandbox_clk_test_set_rate(dev_test,
-						    SANDBOX_CLK_TEST_ID_SPI,
-						    10000));
-	ut_asserteq(2000, sandbox_clk_test_set_rate(dev_test,
-						    SANDBOX_CLK_TEST_ID_I2C,
-						    20000));
+	ut_asserteq(10000, sandbox_clk_test_set_rate(dev_test,
+						     SANDBOX_CLK_TEST_ID_SPI,
+						     10000));
+	ut_asserteq(20000, sandbox_clk_test_set_rate(dev_test,
+						     SANDBOX_CLK_TEST_ID_I2C,
+						     20000));
 
 	rate = sandbox_clk_test_set_rate(dev_test, SANDBOX_CLK_TEST_ID_SPI, 0);
 	ut_assert(IS_ERR_VALUE(rate));
 	rate = sandbox_clk_test_set_rate(dev_test, SANDBOX_CLK_TEST_ID_I2C, 0);

-- 
2.56.1

