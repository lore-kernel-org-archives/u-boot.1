Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF19B606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 20:23:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BknF8rjY;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nwE1BTGw
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 06A2340D9D;
	Wed,  9 Dec 2026 20:23:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wf19BP6huLw9; Wed,  9 Dec 2026 20:23:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5D94040CE2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796847820;
	b=lZKxkauoilchp5MvPR3M8GyAanwV+4ABLD5VshvWeonoBSZ9+8xMCJWvUMcTH0ngxZZE
	 HQAMAxqkgwUjD4EqjjVUOyNPe8ab8RiLWtYUQRIO5zfTeer2CCvA0yXKTMSWwaO3bdVB5
	 +tl3BABV78l1p2OlxZ3h3mQGWlexukTvduYg2kLuuE8/1CH/tFKGgvrxBJN7p82cJF8X/
	 I5iTvXDclI0kUUFcATL0QfN3syOqPONofFogLvL7169qYxri92W5xOhiI6cspDjVl7Ei/
	 MuMFT+3Jskf7BmJ/+/Poe+AFfgfrgPPgaWQPWRDgYnv00r6Q9qs05sirLTctz8DJQyQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796847820;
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
	bh=iOJ7ZJlDzsk6xcsgi8wyviLoa4R90mZfn7AhL5bO4D0=;
	b=D1O2aSY2qJzlzVO8t08waPfOOc4XUHhT5qF/nGejtoCqz5k6pnXAbVVSiI1ww6XiJEzD
	 /ZpzwcmAEK2qscFXFsYgvJsBC5vf2CflvHr/l0sdOtzkhyRek7QbAK30tuqAyY7LhGrEz
	 PTP5a+XXx/w+gSJR54tIpylrmcbvbSS8aoMcKoaHdvVIQXwONt/rBTpPkry3RgcTcgMTj
	 yZZWW2LUKVfALaJddMEtvOdxQeX1tVVoLfN42sKQmZ/Bg9pXY5pFsjE8Y/CQJIiT8QTOi
	 2zA6cReKSiqzGTI2MG26P422v3bLQNTNvpROcUe/fbufebAupqOPsTCSUcbKyCAJ96A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796847820;
	bh=iOJ7ZJlDzsk6xcsgi8wyviLoa4R90mZfn7AhL5bO4D0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BknF8rjYwP13TsgqIr21UVWTqDjMeDLaoNNjEntqXmGZEY5/E61llftLK8I9IKVcH
	 kaECqZ5GKvsgaoIgHL9e2jli2bLo3We8EdH0GcpyPFpBjtfCnnMrzSTARXdBdXPizH
	 842BrXh6uEg5ukzYE2qETBr61i2obiGKeJUmx/drUKClNjBtkdlVyeNWH5Sz01LW/X
	 iMYaMH1YDEsH2aH60NOxj5KISiptr0kCHfll+DorlWyS6zeeHeXfJWl0MLNT9iEoRn
	 ZP9lVc2JRerlOWD3x7GVzJ0RaNPUAUjFsqR1HuqSsSbTELC5UpjLPlzfZvd2DyVLgF
	 sBGc4OzMPl0KQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5D94040CE2;
	Wed,  9 Dec 2026 20:23:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id BC2832FF
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:23:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AD1CC820CA
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:23:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KN3S4gdKvaeD for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 20:23:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ADDBC82285
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=casey.connolly@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=nwE1BTGw
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp1.osuosl.org (Postfix) with ESMTPS id ADDBC82285
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:23:32 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58c9aso801965f8f.0
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 12:23:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847811; x=1797452611;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iOJ7ZJlDzsk6xcsgi8wyviLoa4R90mZfn7AhL5bO4D0=;
 b=nwE1BTGwBFd6zeW5Qub8Z2Qvr+y5maQBMTgr5sNglqTynM6HrHQw97tDOm10O6BJZn
 vzZ1AKh611o5JIOSznSE2iY7gXLYLFQHZY3VrNxJA/DgMn8Am5wxsn3wlnHJY3JcRGBL
 mfknnr9m6Q+Uht5QBA4p5Wfyjn754bG7Cp/CfF20yeWdVwbCwLTGv+uAdcLhNdQaPY0D
 +wnm8evdYlJ3nOtaeMNuZOQeVa0LxPcijxqSq9JpYaPfPZENPEGourR+2+jEUmcZmc+v
 RLojl/gSm/CAxqXCbtyXYwnVjxFglm1C/me+SACEgUEUJTtGzSHn0j9a/c4TzWVUW30y
 /Ufg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847811; x=1797452611;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iOJ7ZJlDzsk6xcsgi8wyviLoa4R90mZfn7AhL5bO4D0=;
 b=NxlX3h2t38VQUHGpW70hQTOLxo3VDDqjUCFEJRr6BNegl/VUb2k8vlnn93Um7fpZLd
 NCLrORnu+svi2Jn4j5ivi2H5YghwOIGnAZ0cVJImZQLfESAVPUWJPBCK04ymtAX59BwM
 iPBT1KhfghF4XkXbqjAb9c/2vEOxyhZA+TWU5c0gCJWl40NQBLxu9kwknSRs3Dg6lTtG
 iWAoAF8LUbty/1KD9QwUyO0un3biojqOddCBPy2xaw8S+7jC1pWEMHOkaNHghCVtMCdk
 0voVgInLAUfk3644VtQemWbfPHbQlcF+KN+L6wlR2gSOpYJvTxZoCHtD5xaB5Rt2DVQx
 skvg==
X-Forwarded-Encrypted: i=1;
 AL+hErExN+UfwSNNntLhzF5avqGVV4N0TPFDJ6alFv4HhlW02DqjyEPZcaPSsdhiJvel/+QfPwRL1Ck=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8UBEi6KXAVm0tLfqMPbrSsynEDNl8WwNmS+MXtk1ddd9xe6n8w
 KgxttqtTrYU+61sHZ98jQ8yln+z2mJL5d3RwG2Zbk7bXVkmW5fOAiVPyAdPphLfVI9E=
X-Gm-Gg: AZFdTZc22WRQajmJ2QQedMXi18G8PqeU9UNk/st/mzths29lqdiw58o8/Vby+Jz38JS
 5c35uScNgmFi566KPbvgD520LiMpMQ8ze5pCE/4iOIFeCgRHKo3+q3qtl19WjhazrGwK0Msamla
 MyUkjhQ4nL3689N1mN+zzkabxitjAitf56MFzvBHR1D44Gyklk8mYNGfcPzyH6aeRJfo3EfFtqa
 RqlUj7h5zwiDXMdskoM0ww7McAGkhE6anK6t/GT8QWbzloC8NHbfsZyQy2BFbkcoLYvPmeAgDw5
 DjMKYKw79CJuoOSnLsBKkBPqLi7+GLgingYGHGBET2R82w+2iIe2jFcUXMvjtMdJj1DCJrP9iqh
 18xhIfiq08dTiGOdNEJXIu5ObuN+OJLKhlSHjQB3DISlvDvtGLLlMgUpgg+3QFwoVS96f76K+zh
 v9OFCUJuR8fHmqcbMZaKQM8HP0YWQlwXhEqVG75iHNBbPqn5MfG+5hkYEQtkPlyoYD0cIkzNrcO
 895a/XPMd3qNNfTVRq3FSW33MsHDVUcHiZ01xP9E2+64rGcigO8WsDIar/loZ8tpYGGSXnlO2PO
 SGwdRtgN4JNgHA1VtiZXyHyZ0dE1y1PcrGIjAu+mhn8EC4KHR6+MJGgNPSYn6EnXtCzoe1H/1IB
 OOQ==
X-Received: by 2002:a05:600c:8709:b0:4bc:d9d:530b with SMTP id
 5b1f17b1804b1-4bc0ed29500mr83288755e9.23.1796847810818; 
 Wed, 09 Dec 2026 12:23:30 -0800 (PST)
Received: from toyger.tail248178.ts.net
 ([2a0a:ef40:13a6:7601:aa3e:e0e0:c114:a058])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029007665sm8913786f8f.38.2026.12.09.12.23.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:23:29 -0800 (PST)
From: Casey Connolly <casey.connolly@linaro.org>
Date: Wed, 09 Dec 2026 20:23:14 +0000
Subject: [PATCH v3 06/11] clk: move clk_sandbox to clk/basic
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-casey-ccf-clk-prep-v3-6-ed8c4cf6fe1f@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1490;
 i=casey.connolly@linaro.org; h=from:subject:message-id;
 bh=M2/KhNv5Jat8L103GdPfU07d/v9YrKkvF6Qv4m9vVqc=;
 b=owEBiQJ2/ZANAwAKAQWDMSsZX2S2AcsmYgBrGbi3Nfc9vlKRGN2TDLGchI00+Tmzzey43CzYM
 hEeYjSSyyKJAk8EAAEKADkWIQS2UaFGPGq+0GkMVc0FgzErGV9ktgUCaxm4txsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwzLDIACgkQBYMxKxlfZLZ2uQ/8CgryPIOnh8gZ0ckwW24I9gEY4we1b7/
 zsaMuugIJzolxK5RFDCrKzF7IKkxv3+k32/xpHoPcV9I6R9EkNCyVlzvKwxUSgzDgSSJ51PIm7W
 aBAudy3w+CXdMxvM7Wr51Mb2zKZYp3qPsNxBrvgWuHYZJ1GEdb9KJ54uKWzvzlWn1HD/shxAztk
 QDEJ9VSzPuTj3+clC7WfiEXeQ8vKRZ/mtZGaSwqkc2bJDhIfY/X44FRaYvgINK5rYsRKxhBI7i0
 lfrLOlS/qYyxRPwinBDTLrVwIg4n9taHgcSEeQGyp5V9cxAGjMaqV6FhTkJqF7McnHqWSHdONiM
 b5Aih7/Hr8MU57FKCRco3yu7B0Q/Q8UWH46K3BC9CD3PaxGEFOQcXdr+kP9yLTYaSJQpsmakAVE
 JaVkLPHKTmd+w8SJHFucCEwVR4Q20ErCC3OcDqNZEvKN7JvPWzvjiZs1Fwj+j7cEo7ey7ypsLWA
 MZaYlqroPrW6mSrXcEbc+JwE1JQtqytlePKy7aYLRUx+NyPZBNddTWcELro87bsZS+cShIIs24n
 aGgmt2OxLSaPHBHx1vYpAQUHu1RJEb+vRRlECzFyFaXd05hZ9sGCqoUBXhx23ZO0Qbno58GLQMu
 kRTJa+8nWWWfZYeRhBVbdGLdIfaBwCtRStHIu333dvLZImRGhgMU=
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

clk_sandbox.c is the UCLASS_CLK sandbox clock driver, so keep it with
the other basic U-Boot clock drivers in clk/basic. This makes room for a
full CCF version of the driver. There is no functional change.

Signed-off-by: Casey Connolly <casey.connolly@linaro.org>
---
 drivers/clk/Makefile                  | 1 -
 drivers/clk/basic/Makefile            | 1 +
 drivers/clk/{ => basic}/clk_sandbox.c | 0
 3 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/Makefile b/drivers/clk/Makefile
index 30a51b1cf116..072b36cf9f95 100644
--- a/drivers/clk/Makefile
+++ b/drivers/clk/Makefile
@@ -60,6 +60,5 @@ obj-$(CONFIG_CLK_XLNX_CLKWZRD) += clk-xlnx-clock-wizard.o
 obj-$(CONFIG_CLK_ZYNQ) += clk_zynq.o
 obj-$(CONFIG_CLK_ZYNQMP) += clk_zynqmp.o
 obj-$(CONFIG_CLK_ICS8N3QV01) += ics8n3qv01.o
 obj-$(CONFIG_MACH_PIC32) += clk_pic32.o
-obj-$(CONFIG_SANDBOX) += clk_sandbox.o
 obj-$(CONFIG_SANDBOX) += clk_sandbox_test.o
diff --git a/drivers/clk/basic/Makefile b/drivers/clk/basic/Makefile
index 4cf9469d2312..bc0282d4e247 100644
--- a/drivers/clk/basic/Makefile
+++ b/drivers/clk/basic/Makefile
@@ -4,4 +4,5 @@
 #
 
 obj-$(CONFIG_$(PHASE_)CLK) += clk_fixed_rate.o
 obj-$(CONFIG_$(PHASE_)CLK) += clk_fixed_factor.o
+obj-$(CONFIG_SANDBOX) += clk_sandbox.o
diff --git a/drivers/clk/clk_sandbox.c b/drivers/clk/basic/clk_sandbox.c
similarity index 100%
rename from drivers/clk/clk_sandbox.c
rename to drivers/clk/basic/clk_sandbox.c

-- 
2.56.1

