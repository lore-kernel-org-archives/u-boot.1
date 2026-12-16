Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4695F606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:32:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Uv0MSQi8;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ycoVFlJu
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C823740FFB;
	Wed, 16 Dec 2026 11:32:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pVx3U3Bix548; Wed, 16 Dec 2026 11:32:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3E01140FD6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420747;
	b=UiTFK2/jTVFyO/M8hlZN5US909EcUi1+LLrVYa7PL47uAVx1lN2XVHNm3NbGNae+QNCL
	 CprT7nEzlXsXA5G2woj0zDueEWLNZO6+D1H/iDqSnwuRMEc4cF8fK7pjk3z4Erj4mM8c8
	 ldpfg1BS35sIh+BH8LFeQwlR4bkmD26vuznUJZXwsBkIIwlvSJUofA4TW5zsctSfvmj1S
	 7/gZMI7vOdjy4gRBBJt4tZ8l5Qqa4foTj9JdabAEAnS3nmx3f3GKzRDMXrL6vT7o93OxQ
	 NxUo737s5Brk1c7+xoeOEYQh7+t4gQ0lPAoCDQIxp6qdu1TUgYhEdG/QrMpkE+s7aug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420747;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ORfz1uD04LxdPEu+rbyxJQsTRgr5qkxZwyo7NsZIm0E=;
	b=sX3+1y4YveBh3Iex9hYImn2lOfRSe4BPoBW+KnhV7XrV1XnE/HgnhJNDuGuRufLUhz4h
	 XvzY928QrD+wW5qFR9qlOughVMB54Lr5GQwIZxizEjw+cy4hXUyBrPFah0FURrqGbvgNN
	 gXgIWZ4d+FZ9Ulb4o73duMTi8es8wSjUbNZOTHw1SRU8rvxXFJAyJkKT3BCJOQJaYdkd6
	 c350JffSQhjNiTIl5XH1zrtEdNyIaBdLRiYZs9x7FzFAPFEcuVLQflrpP+/cEIYuZ968s
	 Bon3beDitlaj+RMzlD1CkFZ1t/ftL72gFqWQ1f3sV1OCE2A/lzvlskuh/pd1dMvT7vw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420747;
	bh=ORfz1uD04LxdPEu+rbyxJQsTRgr5qkxZwyo7NsZIm0E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Uv0MSQi8RtNAOb87xm9yNAplcMnjSU7Y6fJFM39NbrvqmNjBgkvmEXNuTw7yKcSAy
	 nouedp1sT354fh1DABKAhOEVtu4PqTaV244P1jfBSwbb5DwrljvZNrNBJ8D81vmtln
	 CdFkZtC1CxZ8ytduH6qPR6nYAz7PsIYqJmIIG+H9ZvtEHWKlWVr/P8C5x6YmaGin/t
	 Mm7TF2BQE223ZqZya9CxGY7FaSpriHR5mrRlwsjCqd+x6VY1sRbqNXFDjPFN0m+T07
	 PvKex/ooV4VrjkLvDpa9XGIWACdETirR0stepWgNqga0VPI1//JGShsocCfo2Ge0JK
	 wXOg02/7jGKLg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3E01140FD6;
	Wed, 16 Dec 2026 11:32:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5DF42762
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:54:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4FA5D60E17
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:54:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r4h_Qu5aHLWg for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 09:54:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5B4CC608BB
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::534"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::534; helo=mail-ed1-x534.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=ycoVFlJu
Received: from mail-ed1-x534.google.com (mail-ed1-x534.google.com
 [IPv6:2a00:1450:4864:20::534])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5B4CC608BB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:54:42 +0000 (UTC)
Received: by mail-ed1-x534.google.com with SMTP id
 4fb4d7f45d1cf-6bb06dc1ffcso258131a12.3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 01:54:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797414880; x=1798019680;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ORfz1uD04LxdPEu+rbyxJQsTRgr5qkxZwyo7NsZIm0E=;
 b=ycoVFlJuu2gdUZtFmXX5e5oRZWfupgFc4kEBgIof1y4WOvOTSFg+ABaG2mis0k8Rbz
 qOcXg+3uRGmbNtrcHy+M1Xc3i84hGDdmpbX1+xnz/wPfOus8sBBBM+HjGRfUQZRnUXD1
 doqRLBOlE3+JDf3sqt3ZCVCZUx2B5LQ681gnN+zz0p8cGOavaIZoKllEDmdr4/08G59f
 0Q0S0dIN1SJ29d2oxp1yvkpc2vc4ROM4jcys8u7AQ71GLewbx+5+u0lZFYQYJ8uEz3ar
 2/ipUWmaduvPpzRgGIO7sHaYBomsIC98fZaVWKQgJJUCZvODmarPSvbA6IVpun3YKgTz
 WnIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797414880; x=1798019680;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ORfz1uD04LxdPEu+rbyxJQsTRgr5qkxZwyo7NsZIm0E=;
 b=akR8oQ/eC01KTTqJm+MJO9rZ3ROnlb4iAUS7Ai4bP4Z0SWo7t0l9uPmLiNHb8i9GgJ
 +3piCtXupLEMRBQVGlx/+NH8eIocPlb50We0NKx4qUiiL/J/6QipU8IgdG+QzbWzQNj9
 j2zRdXZU1qQvWwCSfUkuXW4vt8zFiKKAwBY+EIZEz7Mn0PiKUUZumhxaZ7G9mXP9x1Hu
 SEOBQTvH5hvZUiabHicr83L1Pq7ZCpR5bZm7Pi22FU6eIHpLph5vVm501WvhYiWS7lLD
 Lbx9xTETGWNIaXqM3qdSKt/mX31fA8asOiBoZHX6a093S9OnS6kH/OGU/T9mwVXa6TOM
 Xlrg==
X-Gm-Message-State: AB4q+uHIvDf6yGi05Sf2lN9CSx1fr+dNV/zMZrWuOEfUjoRiNLW1sk0A
 vtROifxS9dnFQjJd8u0Q/i2V5xOa6+Ajz0nPCwFzOaZBt0wn2WdHQuzOzhqNPeNN2Vfl0mUDKSb
 SP91r
X-Gm-Gg: AZFdTZfrUt1yL2uNLdmV0J9lRD5187Ng5m1RFlcB5+RM+Sd2Xr4YGp8ZszxtfO5R/7w
 73g5ACA0oBTeoJaDsuafzkcCR3Q18UO7gslkb/lLWAOXiAS39k5teDQm+5uUXMLRE96Yi5adK1+
 iSdsbTAT/RKvgZ5e9wlS5OjJe7Xdh82JisFX+SyWjjFovUYeylUU28isQ9OESqgT+eyvHHUAIKX
 vLnUxfVWcdpJZOpktKecK/79QlI64MR9tERGRtr5RR9UeKu1yB71YdiCFEMSwf+ZJTphKWOU5g/
 H8JqJtVlfDq0XxXC/hJQlEYxIYSErkRdN2xZIaAZYE03avyy6Yl1Edk8hSsza8ZT9PI3XDlXY76
 XFIWRkE1bz4IJTkZU6rBmRWSPcW+3WzkQqIrKAVWX0wNkPYgd6+QdpcmRyQZA59rt4uc3Q0lND5
 vt+lRQ2CD5i+pQxl6s8IOeEi/WvgA4/5J+Mdlg9ZscfRX44civjZ7Ls01kasp5oh7sqbq8BQFZI
 TqDmpg6pK3g0LjI+ZzieJ0iz8KCTlLX6Hz/hiG5a6avuxApssl7f3KD6Y/R+TFapt5NsblhH4vx
 5Ju1jNAJUPlaWcMZX05P2OuB+VUyZi/Q5UWLlvsAQbjd6rlO7a2jdUwCAl4IWpGgcYu2OxjZoO2
 l/V5iegULXthh/qpU+twpH5/3hANzGLE=
X-Received: by 2002:a05:6402:2383:b0:6b4:28d7:7b63 with SMTP id
 4fb4d7f45d1cf-6c92bcab9a0mr1735422a12.0.1797414879464; 
 Wed, 16 Dec 2026 01:54:39 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c805650e7asm1596726a12.7.2026.12.16.01.54.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 01:54:39 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: marek.vasut@mailbox.org, trini@konsulko.com, ilias.apalodimas@linaro.org,
 michal.simek@amd.com, lukma@nabladev.com, alchark@flipper.net,
 jerome.forissier@arm.com, dlechner@baylibre.com, anshuld@ti.com,
 sjg@chromium.org, Thinh.Nguyen@synopsys.com, mkorpershoek@kernel.org,
 love.kumar@amd.com, quentin.schulz@cherry.de, s-vadapalli@ti.com,
 Jens Wiklander <jens.wiklander@linaro.org>,
 Anders Roxell <anders.roxell@linaro.org>
Subject: [PATCH v13 36/63] usb: dwc3: import from kernel v5.11
Date: Wed, 16 Dec 2026 10:49:48 +0100
Message-ID: <20261216095016.1971946-37-anders.roxell@linaro.org>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jens Wiklander <jens.wiklander@linaro.org>

Sync Linux kernel dwc3 changes from v5.10 to v5.11.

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

List of commits: git log --oneline v5.10..v5.11
Commits imported:
0e5a3c8284a3 usb: dwc3: fix clock issue during resume in OTG mode
a5c7682aaaa1 usb: dwc3: gadget: Clear wait flag on dequeue
a1383b3537a7 usb: dwc3: gadget: Restart DWC3 gadget when enabling pullup
ce722da66d3e usb: dwc3: ulpi: Use VStsDone to detect PHY regs access completion

Signed-off-by: Jens Wiklander <jens.wiklander@linaro.org>
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>
---
 drivers/usb/dwc3/core.c   |  2 +-
 drivers/usb/dwc3/core.h   |  1 +
 drivers/usb/dwc3/gadget.c | 16 +++++-----------
 3 files changed, 7 insertions(+), 12 deletions(-)

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index 841daec70b6e..3101f0dcf6ae 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -1758,7 +1758,7 @@ static int dwc3_resume_common(struct dwc3 *dwc, pm_message_t msg)
 		if (PMSG_IS_AUTO(msg))
 			break;
 
-		ret = dwc3_core_init(dwc);
+		ret = dwc3_core_init_for_resume(dwc);
 		if (ret)
 			return ret;
 
diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
index 2f95f08ca511..1b241f937d8f 100644
--- a/drivers/usb/dwc3/core.h
+++ b/drivers/usb/dwc3/core.h
@@ -285,6 +285,7 @@
 
 /* Global USB2 PHY Vendor Control Register */
 #define DWC3_GUSB2PHYACC_NEWREGREQ	BIT(25)
+#define DWC3_GUSB2PHYACC_DONE		BIT(24)
 #define DWC3_GUSB2PHYACC_BUSY		BIT(23)
 #define DWC3_GUSB2PHYACC_WRITE		BIT(22)
 #define DWC3_GUSB2PHYACC_ADDR(n)	(n << 16)
diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index 78cb4db8a6e4..ee44321fee38 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -1763,6 +1763,8 @@ static int dwc3_gadget_ep_dequeue(struct usb_ep *ep,
 			list_for_each_entry_safe(r, t, &dep->started_list, list)
 				dwc3_gadget_move_cancelled_request(r);
 
+			dep->flags &= ~DWC3_EP_WAIT_TRANSFER_COMPLETE;
+
 			goto out;
 		}
 	}
@@ -2083,6 +2085,7 @@ static int dwc3_gadget_run_stop(struct dwc3 *dwc, int is_on, int suspend)
 
 static void dwc3_gadget_disable_irq(struct dwc3 *dwc);
 static void __dwc3_gadget_stop(struct dwc3 *dwc);
+static int __dwc3_gadget_start(struct dwc3 *dwc);
 
 static int dwc3_gadget_pullup(struct usb_gadget *g, int is_on)
 {
@@ -2145,6 +2148,8 @@ static int dwc3_gadget_pullup(struct usb_gadget *g, int is_on)
 			dwc->ev_buf->lpos = (dwc->ev_buf->lpos + count) %
 						dwc->ev_buf->length;
 		}
+	} else {
+		__dwc3_gadget_start(dwc);
 	}
 
 	ret = dwc3_gadget_run_stop(dwc, is_on, false);
@@ -2319,10 +2324,6 @@ static int dwc3_gadget_start(struct usb_gadget *g,
 	}
 
 	dwc->gadget_driver	= driver;
-
-	if (pm_runtime_active(dwc->dev))
-		__dwc3_gadget_start(dwc);
-
 	spin_unlock_irqrestore(&dwc->lock, flags);
 
 	return 0;
@@ -2348,13 +2349,6 @@ static int dwc3_gadget_stop(struct usb_gadget *g)
 	unsigned long		flags;
 
 	spin_lock_irqsave(&dwc->lock, flags);
-
-	if (pm_runtime_suspended(dwc->dev))
-		goto out;
-
-	__dwc3_gadget_stop(dwc);
-
-out:
 	dwc->gadget_driver	= NULL;
 	spin_unlock_irqrestore(&dwc->lock, flags);
 
-- 
2.53.0

