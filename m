Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E059606A322
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dINEByl2;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Qhs0zlp+
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A2D7481F54;
	Wed, 16 Dec 2026 11:31:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gb_knJoSw1mO; Wed, 16 Dec 2026 11:31:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E84A981ECF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420685;
	b=C5HkxEWv9T+jnz6M4pacG8eyCfksvaHWBs1y3VBcfzR87NryP6NDAqc+Qn9xAqF11cec
	 +lk9/G7TCUK80LEWhkjS4JtCClYMkrRZaiy40EynI0J6P9TsgPdMgl2g6EFYkWFpxkt+b
	 UGGp7we+iAX2eAwdOnSpaLxuu4y967aU/T6bI0EHUVJzPF0sJMDClxyD+VGjDMDOfLjAt
	 BUhtuWd/vbzRMLH9WpWcSTmod0alLJR7ejWq2gvfP8JMUlWqnVf+p4ryGjou3n8jcoesj
	 4JYjXrByI6skO2ou4gwyIEiBgYt6BcPa+NJGYzOQNlSW4bVPhri9nSV4thLPrp04B6A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420685;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=+EVoh8XxOEFKgm1TTfgZtymBd7LymCMMMb5c9KyxQVE=;
	b=GhMfqUsjbX1ZQ9iyBCaXQT/xZh64mjSBU+JtiRi8BkRF/xAmamT3aktsZ4eduZWiwwYa
	 988CcRcyHm/vClaENbbo4Z9/zf6NnNzfJLexk7rNxm/YAjv0ev8Jhc81QLG15PcnrILOR
	 RsEkvzyii0xRLoB1Czh0SRH8SVa48taz45uFD5ftjp8wH6kCW1iDKv8U24XUmNMh02wRM
	 SfFHk+09zpM05J7xGBCTRkP6o8qttsd3kTmQSYpHCCHnuBsCA+vhdySUkC+wNk98ZWbpy
	 ob/WbRppUvohHcT6TqpGYuxYzp14L+jOUPQneCDAqZ/7QqlgvnY4wm2hQleprhsTFKA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Qhs0zlp+;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420685;
	bh=+EVoh8XxOEFKgm1TTfgZtymBd7LymCMMMb5c9KyxQVE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dINEByl27l91yjd74z1cof/sLk5eG7YmrebqqlFZIn1mB98FRzoCbjv3yv+mfj2DN
	 cN0Zv2o54+fjS4y9Tler3afsZpc21GRbXwPc1tqzo30XkLqo7URp0xgTced8WvUVuY
	 vmczo2a0n8bDnWiDTgdBRljS0jndRYHV55NzpOvTWiHeRYFC6d/SpXX3MF1ZduaW4e
	 QBQd2NvlIujhFKlYpTwBvRLjzpS3PUWrqIi5/b7WvL61oFC4G6m9LEVB2EcskBOp5a
	 ZsGK6REXRpLzC70YJVi80UsHc3m6B293M1qlqyfJGOlUlzku3T6A1jKx0sYF45W4wz
	 7w0Y/ycI9PoiQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E84A981ECF;
	Wed, 16 Dec 2026 11:31:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1F8691E3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:51:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 112B782123
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:51:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2cQEIdF2D4hw for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 09:51:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2B60582124
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::52e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52e; helo=mail-ed1-x52e.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=Qhs0zlp+
Received: from mail-ed1-x52e.google.com (mail-ed1-x52e.google.com
 [IPv6:2a00:1450:4864:20::52e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2B60582124
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:51:02 +0000 (UTC)
Received: by mail-ed1-x52e.google.com with SMTP id
 4fb4d7f45d1cf-6c2fa8127d3so163538a12.2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 01:51:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797414661; x=1798019461;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+EVoh8XxOEFKgm1TTfgZtymBd7LymCMMMb5c9KyxQVE=;
 b=Qhs0zlp+uYGjx60siVenT+9l54Fl9uH48831XpT1eMGXoGBspc3ZzW0bN26vRr7R+9
 rFZqwgSeDKV0RYbzjF6SpBphO2tQGwhglxYAfQdDgW12dWAk7Wfezh+m9UoxCGf2IMwP
 5t6U2HaYO0Iw+D1l7zR2/Pk+z4EHPADoXhTDknbAvdhP2vY2fY0kn3Lla0m2WRHPGEEc
 QFPq4oYG0lhVDBZ06gPKI/Zi7SidsC29JQAo0HdZgE75YLkn2bFW+O1/0ImtdQnzCukg
 b8EqRXaHarib+KPFJhs/FXyO1uC/A9eYCmbQ08VMko0XFdG5hQfeWgvCVOBF9YpSuweW
 iTfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797414661; x=1798019461;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+EVoh8XxOEFKgm1TTfgZtymBd7LymCMMMb5c9KyxQVE=;
 b=gnFgIx8DR20AbswHeXY5DDILRu3X4mVO3WLhQ1o3t8rAprab9UNfwNHFt5vTWB+7lO
 m8A3FC15aTWr1GGwuYEnV/66f8SVeQf/NJKANEsEGLNGNb000BcKq8Rg+dKlaC4VUWXD
 xr66VH1pIlqLP3o0rtX5mYkeJPIS8OzHNi+Dfryw5WQHXWTkyW1bjhR2kMCUSPtrv5q9
 YvFz0RexMXKBH+1K/3MseRVnqJXuaRtGKkjHrQQo8vTWgtaISdhtNpU/6w6lkyteFNrh
 TGpq0y8Z7HRlcpt1E/xmjXrxLDWLLNCKLRGJmeD4PCq3oH1myrBIJCnKKQSbNd48W+ee
 3sbA==
X-Gm-Message-State: AB4q+uEKgT4R7oDS7os9rpGrY+5J05UrYxtGhochPqCDDwa947ztmjbj
 sAWBAnmiw/kMD1kT9NJTZQlKz6dsLrsY2MBejazVoxSsZut1rXI/+Rtf9L7os/uj562OHsnmYAT
 +uzwR
X-Gm-Gg: AZFdTZdNriiqxF61ksrFmLjW3/VL86FZJ0bgFm65Qj+oB1KX6jqVip1xbeKUf4Ec8Gb
 UWTDVwhWrMUdEXORmbg7UAR68a5HYcc+eHVwX22z+fJDMbuotHH8UIdPW9Q1+H/4WmjiGK+aSzr
 E1QRGJ/1qXiT5QRtU3jvvgxvF80PuDcIxASs9g+cQmF3z15X9X4J28OAnUOxuZpJ/CAuhzb0y2/
 NoJvgBZT3gyY+94nMvjHhQEqXyHEwWz17VugkyrmgXQH2Zwq2nqFJHaCEu9MGY30jrG9/B8dach
 6CxcMm4Nv4y8kyJQe/JCNR9MndXcadRj8YLAGqRpzTobNgzPsjJ/2uLq7Z4qMQZ76Tv4Ea9Jiai
 pk95IfbX9/osgzPiwfxpnQStRHzkWFIOzn4+/+fMKIcGsuRpbrlDl04VlydgbHIx5ot8C3XMRfZ
 kTU3w7Lv2EW/xGCPIe9q3Njkb1INxDQoC840i90fgok/pZPq4xxosVz2n+eRuVHqbjSwX6gZ7Lg
 UuiW80wW8c2pkW4Q8vClXhDPUN//I1vU9vwzsobG8KwJK7tT14kKdjJDWm/tdoQMxbzRAbb5t/J
 GKqfCZRCbLakXNcHWeoX5QINLw0m2aL1QxHh+cyL2u0MF/+SCdvrUiQF/XVduuLPsmil/4tVmZo
 X6Q/vW5jz/I9A/6ygIaPpPg238qtWtmv4DZ+1vEFtyjzlfA2/ukyX
X-Received: by 2002:a05:6402:a20c:10b0:6b7:dace:635d with SMTP id
 4fb4d7f45d1cf-6c92bcabfefmr1711011a12.0.1797414661009; 
 Wed, 16 Dec 2026 01:51:01 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c805c1d950sm1645429a12.21.2026.12.16.01.50.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 01:51:00 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: marek.vasut@mailbox.org, trini@konsulko.com, ilias.apalodimas@linaro.org,
 michal.simek@amd.com, lukma@nabladev.com, alchark@flipper.net,
 jerome.forissier@arm.com, dlechner@baylibre.com, anshuld@ti.com,
 sjg@chromium.org, Thinh.Nguyen@synopsys.com, mkorpershoek@kernel.org,
 love.kumar@amd.com, quentin.schulz@cherry.de, s-vadapalli@ti.com,
 Jens Wiklander <jens.wiklander@linaro.org>,
 Anders Roxell <anders.roxell@linaro.org>
Subject: [PATCH v13 03/63] usb: dwc3: import from kernel v3.19
Date: Wed, 16 Dec 2026 10:49:15 +0100
Message-ID: <20261216095016.1971946-4-anders.roxell@linaro.org>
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

Sync Linux kernel dwc3 changes from v3.19-rc1 to v3.19.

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

List of commits: git log --oneline v3.19-rc1..v3.19
Commits imported:
39e60635a015 usb: dwc3: gadget: Stop TRB preparation after limit is reached
ec512fb8e561 usb: dwc3: gadget: Fix TRB preparation during SG

Signed-off-by: Jens Wiklander <jens.wiklander@linaro.org>
Reviewed-by: Simon Glass <sjg@chromium.org>
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>
---
 drivers/usb/dwc3/gadget.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index f03b136ecfce..8f65ab3a3b92 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -882,8 +882,7 @@ static void dwc3_prepare_trbs(struct dwc3_ep *dep, bool starting)
 
 				if (i == (request->num_mapped_sgs - 1) ||
 						sg_is_last(s)) {
-					if (list_is_last(&req->list,
-							&dep->request_list))
+					if (list_empty(&dep->request_list))
 						last_one = true;
 					chain = false;
 				}
@@ -901,6 +900,9 @@ static void dwc3_prepare_trbs(struct dwc3_ep *dep, bool starting)
 				if (last_one)
 					break;
 			}
+
+			if (last_one)
+				break;
 		} else {
 			dma = req->request.dma;
 			length = req->request.length;
-- 
2.53.0

