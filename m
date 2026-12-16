Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D79E7606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:32:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vHTlcNgP;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GRDsRmkn
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B63CB60ECA;
	Wed, 16 Dec 2026 11:32:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2p8YHjxDTjsK; Wed, 16 Dec 2026 11:32:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0B25060E9B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420718;
	b=fqq6djRAIL9D/cGP32COOXiSyGmN6XH+e90QxOs+6Nze7X2OtCYFHO2F3I+EhhwTrNtU
	 PATPtynwT5Oeq5zCbismzNBNBndTTKTpF8Vx4e09kIdUSi1tzi8h8yXJqWAGOgTwH+ecb
	 ccHjr2XOf5c/FrircSE/teX7r9882Lp6ZioRZNkss32o6WAle6w2lTOIVxm5GQ+ambaoh
	 Ifdgi9GfJvMHho/E2YinCPXnvUjNxVrSoP2IyiukKd8c5otE6qDbcqqg8k5Gcdvf2xC9x
	 tGqOo0Mh90lbxuj13thnnSUyEAYdzEyS0db68K/vEp0f04OWUeXw3Sa2RiqACBZlN4Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420718;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Z/XSFvz+BpEp3exlTwvYDve6FFo0jOKQHaZWopIeGc8=;
	b=jnXIq8HqeWmN7XppxeVWt/RWj1zfwuHQLuMf6okDqSIIHLP4khBhiD65QDogtTy798YY
	 bX7HmK9I3ytv6XaPkXA0lP6pm7DnvKR8SkOLXWb9Oe3RbmDcGWXg1EnvWlTMG/xI7PV2i
	 rKjisTILd5VQldhxDeIH0atlMQWoe83/OyGyT7OJnkcV3IFKAsGaKCbYIs+eMh8/IRXTw
	 OcQP/rykJDw3PS6/io7Qmwm0UC8FHlV6EMNWh7pEAQojWUkZI3JSTERUpv+mXrnyKdsbv
	 DtLwygk+ekYgYXFjGtphnWQFDiPvVOcEQQVOTZ5JaKhlS+m+dpw+TfTdZoKKrfbsCpA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420718;
	bh=Z/XSFvz+BpEp3exlTwvYDve6FFo0jOKQHaZWopIeGc8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vHTlcNgPgASBvwrR6weSF9hVYCS+xz6t3kvB/Llh303nqUWgSVU1imQIA9hBZ1zCl
	 X91s/5q0FyDAvl/GQDfTi9qeuv6UmAIu+bBnhyJGpr7XygYc5Y3XeEIzoMdvjKWdLC
	 v4bW6mdLFKMQ7nbxkVUiKOzUQfV+o7fsUJNmynjPrMoxcpDKjCU9nhgcVbxSK6mtDK
	 bTADuzzJhfO+UHLvXd4VJ4DBkO65Y+82qHPb8CZbOka7UfhDf4TjeQO1a7dbk7x06S
	 lgiH60y7tAM6jjmJ+Mxfz/P+BPWb3e5XCa+PAnKjTqz5eHa+eb+sy6rYm/y954PYSf
	 R0j6shAY4AxLQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0B25060E9B;
	Wed, 16 Dec 2026 11:31:58 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id E2B894AB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:52:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C8BAE40CE1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:52:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zcPOsa_9xTEa for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 09:52:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F259D40F44
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::52f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52f; helo=mail-ed1-x52f.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=GRDsRmkn
Received: from mail-ed1-x52f.google.com (mail-ed1-x52f.google.com
 [IPv6:2a00:1450:4864:20::52f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F259D40F44
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:52:21 +0000 (UTC)
Received: by mail-ed1-x52f.google.com with SMTP id
 4fb4d7f45d1cf-6b87040a20bso242613a12.2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 01:52:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797414740; x=1798019540;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Z/XSFvz+BpEp3exlTwvYDve6FFo0jOKQHaZWopIeGc8=;
 b=GRDsRmkn6Xc54j+cebEQNNk4owZ2bWiibfBepdAU+XiVdzsSvDHh5P2epZhlH1gQk3
 NpSFN+gnHpzsX33HY/Bc07rciIwqmibRKwxzt5knYJxvSYPaUEd1BADcBxL9/FylUetb
 MzvvNTniZ9Ydgv8UW4R4tjisUYgxnO1Sg+pLrQfUsweCWQsGJfdcsFEfqQ4cRke6FUwF
 bh/c+Rx6en+ObIkIIqZLqjt6zrLtXYgWXOUCI7Y8n31aYuMGU1Q3zfuOKMzg/llnH9Qb
 VdqRiA7Up6i2RM+1wtHQsOdHQ2GpKULKKqOoZ1tc4e+gnwFPtKzV+ghiPgZSEAdx5cic
 9T0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797414740; x=1798019540;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Z/XSFvz+BpEp3exlTwvYDve6FFo0jOKQHaZWopIeGc8=;
 b=EzQeZd2l9V8cACgi1I53jEIB50YICsa0W4nY5Z+njax7NQOGRFRLrAwM26LGm7aSzt
 AfOc7CDMGRhvhUMw17RoRkd/a7L6YZ2Thf1KUZG/RUy61rI6cujSPw+cNcsZ0aOgsAqi
 mreYcUKMlmW97iLRWbFkhIw3bsOApjDFOF04v7WG79COyK2yM0lnjyC99CPcoeZl0AUd
 e8HfXdWgt1Xf6GZFQ+lbEwNHYkR7dpsVK+B+4vtzIIhUrMXZOrXYpkDi1awDlIiu6BWs
 rzb1FFT2I6Fk/m//Kh913tBTqB5s68iyuwUAze6IOJQ2WZ5MpyFMZUWaB0g5D+sRL0op
 mddQ==
X-Gm-Message-State: AB4q+uGWQMP/GGb/FXRMkRoPfeEz6mX/RqhZLjEJtvtdgYXp3C2v39B7
 QCc431JN/4mcFrDxVJT2KJ3n/rN4Z62uXvsXVtyOTIIHVErb5k2N0Qowa59WhOA3IwBWaS/53CD
 MAUMV
X-Gm-Gg: AZFdTZdLUuHMlerjpWjHOS0ntE1gPKGpzMHPCnxOrPrJ/LzdZuJkz8gM+3yoWXgXGDG
 0CeF9pwSCKCKfiVhAi8sLfskUwa+D6jq0MRgd09jjQlbGX+F2JLKyWlhpW57xBsVlztHSKLYesK
 gJJB4kpQHXxmfVcTbM+uENxk03K69dwIqCFaseMbRi7NKE9fugtlFBleH+FvlAn8CDagOrsH1hx
 PjLPi1EctKFn6WcoAuw2jgkCDMltlBG9OUchPK9csVf3K+lOpZynglcU22WRpLOrUw+CaCPwzz8
 7qrRx57B8G1QhsLFQP8i1MG/IxzosPXNJL/X56ZZI21JpibXzcloYVC5WVmYa0UPxrVgfPj2SMC
 b3PY+W0LRQQ1u5mWDPzhtQZzF13LB2KPO4HLWrTBDt2UuYeMC0bg1cmuKi5OL9+E6hO0J3L3fd/
 0XQoitJAeK6iOf4kiHNWWagvgdBRpy8phb6JpFp0uYaSCU3IHdNl6tkTz2fQLarQ6397zDDDv24
 JeOacQVGsX1fHiu2A7TM09rwTjcz3vqXOcT8YkRfiu048fIsn+EdeHUg7LjxXAYzkLaYGevlHXs
 TmxSpUaVXX/nQecAIoPnByBVg2S4qrMA9KQxz4JFIag7mk2WxkVuvSQwRcxEzybX0CLx5yP1waM
 dOUNs4wIjcLr6rt6j3RyTe2NLDliTU1o=
X-Received: by 2002:aa7:d49a:0:b0:6c9:26ef:ff1a with SMTP id
 4fb4d7f45d1cf-6c9337ebdffmr1721061a12.3.1797414740188; 
 Wed, 16 Dec 2026 01:52:20 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c805b28464sm1579494a12.14.2026.12.16.01.52.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 01:52:19 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: marek.vasut@mailbox.org, trini@konsulko.com, ilias.apalodimas@linaro.org,
 michal.simek@amd.com, lukma@nabladev.com, alchark@flipper.net,
 jerome.forissier@arm.com, dlechner@baylibre.com, anshuld@ti.com,
 sjg@chromium.org, Thinh.Nguyen@synopsys.com, mkorpershoek@kernel.org,
 love.kumar@amd.com, quentin.schulz@cherry.de, s-vadapalli@ti.com,
 Jens Wiklander <jens.wiklander@linaro.org>,
 Anders Roxell <anders.roxell@linaro.org>
Subject: [PATCH v13 18/63] usb: dwc3: import from kernel v4.14
Date: Wed, 16 Dec 2026 10:49:30 +0100
Message-ID: <20261216095016.1971946-19-anders.roxell@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216095016.1971946-1-anders.roxell@linaro.org>
References: <20261216095016.1971946-1-anders.roxell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 11:31:19 +0000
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

From: Jens Wiklander <jens.wiklander@linaro.org>

Sync Linux kernel dwc3 changes from v4.13 to v4.14.

The following files are preserved across the import:
Makefile Kconfig dwc3-meson-g12a.c dwc3-meson-gxl.c dwc3-omap.c
dwc3-uniphier.c dwc3-generic.h dwc3-generic.c dwc3-generic-sti.c
dwc3-layerscape.c ti_usb_phy.c

Skipping unused files:
debugfs.c drd.c dwc3-exynos.c dwc3-haps.c dwc3-imx8mp.c dwc3-keystone.c
dwc3-octeon.c dwc3-of-simple.c dwc3-pci.c dwc3-qcom.c dwc3-qcom-legacy.c
dwc3-rtk.c dwc3-st.c dwc3-xilinx.c host.c trace.c trace.h ulpi.c

Note that this is a raw import and doesn't build.
A fixup commit at the end of the series fixes that.

List of commits: git log --oneline v4.13..v4.14
Commits imported:
551684708356 usb: dwc3: ep0: fix DMA starvation by assigning req->trb on ep0

Signed-off-by: Jens Wiklander <jens.wiklander@linaro.org>
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>
---
 drivers/usb/dwc3/ep0.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/usb/dwc3/ep0.c b/drivers/usb/dwc3/ep0.c
index 827e376bfa97..75e6cb044eb2 100644
--- a/drivers/usb/dwc3/ep0.c
+++ b/drivers/usb/dwc3/ep0.c
@@ -990,6 +990,8 @@ static void __dwc3_ep0_do_control_data(struct dwc3 *dwc,
 					 DWC3_TRBCTL_CONTROL_DATA,
 					 true);
 
+		req->trb = &dwc->ep0_trb[dep->trb_enqueue - 1];
+
 		/* Now prepare one extra TRB to align transfer size */
 		dwc3_ep0_prepare_one_trb(dep, dwc->bounce_addr,
 					 maxpacket - rem,
@@ -1015,6 +1017,8 @@ static void __dwc3_ep0_do_control_data(struct dwc3 *dwc,
 					 DWC3_TRBCTL_CONTROL_DATA,
 					 true);
 
+		req->trb = &dwc->ep0_trb[dep->trb_enqueue - 1];
+
 		/* Now prepare one extra TRB to align transfer size */
 		dwc3_ep0_prepare_one_trb(dep, dwc->bounce_addr,
 					 0, DWC3_TRBCTL_CONTROL_DATA,
@@ -1029,6 +1033,9 @@ static void __dwc3_ep0_do_control_data(struct dwc3 *dwc,
 		dwc3_ep0_prepare_one_trb(dep, req->request.dma,
 				req->request.length, DWC3_TRBCTL_CONTROL_DATA,
 				false);
+
+		req->trb = &dwc->ep0_trb[dep->trb_enqueue];
+
 		ret = dwc3_ep0_start_trans(dep);
 	}
 
-- 
2.53.0

