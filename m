Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2CD8606A336
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 10:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xI5QZL2C;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8Wybfaq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4FE836081B;
	Fri, 11 Dec 2026 10:43:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 88Rf13pXCmEa; Fri, 11 Dec 2026 10:43:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A4AE160681
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796985805;
	b=ljrIJi9SbzmKIp1rqHlMPj+fOphz7umfuz4N7Ur2tbEvQc7N6xNhOQDAhMrZ+Dg+Rbcd
	 gdy1K5CaRKxJSvvnX3gq0gDdy1DTlJ0uJYGIoJkxsSAfQpVmY8x40INpXbTVqIK6U913w
	 BR6/4Cg49y2XUI1U8aEly9tJVTVN5JMlFKadqqDFqKkWvb9wHqjwN7NSVe67v5uA9I+Fl
	 IGaYtuAsavXW1eZoJZusOj8VY1qWGId17DFNujyl243xRFKeolPQgFOsYLV9WBGmmWLyF
	 ml5XQCpUu+tnArjGKSxFWzzVRyuH/uRdIxMC7cO5nmQzTBrcoHwTz+HT6zUqZQ1bTcA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796985805;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=5Ll8+JqU/pkL6gZPIw4cRCaGZcPUf1Q1a6xnUb3WWSM=;
	b=JdV/vVilTWEn3Qcux27imF2KKdTeAPRl3ZVr4bkA/1VGzpcPgCaWMcIPL5bigOCIXxdt
	 JiRZ0miFx6hKZ7wzpwHPu0jXPo+yb4EeLx9V1cX1pMZ7LBq8uxJwXwp/frUTAiy4FN2uJ
	 KspuuDy23H6xNTezI8SJcpkOI5jQYNQCJln1x1YxkWd7Ai4hMR/28HazYdL69E0tdDCZd
	 wBI3iiGnk4M17asRDeLCLm6vTJJOgE8LxnYM7ViOv9nm+h6OsF73uH+ziVomdQ9FDY2GT
	 Nc9g/jmZp14kvlAhE+A0UxJwgL7MJgw1AXulSn1LSUmJMLzieaLsc19WqUoQm9U7ZYQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8Wybfaq;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796985805;
	bh=5Ll8+JqU/pkL6gZPIw4cRCaGZcPUf1Q1a6xnUb3WWSM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xI5QZL2Caaca5+WHBoBsLUjvw/digKtj4raf+CY8MoioAEEtycYL7B0muCTdfwKeI
	 0C9btyW8Qgj1dEwAXHgdOv2fsG09Qh/7mmbgVcXhA9oQm3yjeuf4k/gwOmwh1BXMFt
	 g13JDUbVvNpDqhuT2PE8+ocACIUFmMt2faQCghHLlzMobAd69UsJdyva/JshNO7w4y
	 Ld7+RLNemu4lzW2uYGEpIdW1JhzyagMogoK/xw90EEvCwpEglemabh0HteCPnk+ZQF
	 cIcDj9AKNr+PhA6qCVJwvfqdDgYR1IRGnJkGyFkXDXe8hukAnEC6t6yFZoB0xyAN8k
	 CLjV+sBCN1Y0w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A4AE160681;
	Fri, 11 Dec 2026 10:43:25 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 88619372
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:43:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6DFFF60687
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:43:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8So-W3_DhRD9 for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 10:43:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C582260681
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=Z8Wybfaq
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C582260681
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:43:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2804B450BF;
 Fri, 11 Dec 2026 10:43:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D13641F00A04;
 Fri, 11 Dec 2026 10:43:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796985802;
 bh=5Ll8+JqU/pkL6gZPIw4cRCaGZcPUf1Q1a6xnUb3WWSM=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=Z8WybfaqkRJs83LGzEwlsm5BZ5nLb/qMd8T5u98EVopSjDfMV/WCbTDOG19+YQJDn
 wXoPu0fLip1xhdmGbJxF67UCtNLRwtzoyL7Bq0dXisvOXbH/T/ntSxdCR8jXd5en+R
 0K0w4R3IPo8aw+3jESxisDr+Q42GO5rJ1+b57w+xo40FInXIYFkrrguToQ7dGA8evY
 WT8jJRR2VAfXeXuIs6iPozhUlzfsRMNm0EGLGHQZg7EBDYm/ueilClThsR4Vijh53m
 QZewyutidXXDK1Nlu78vYA1UnGDFhhXQARhcxv+2lHCA2zSz4NCPcEXMh/y0AtREwy
 wqzXYgC+6u6kA==
Date: Fri, 11 Dec 2026 10:43:15 +0000
From: Yixun Lan <dlan@kernel.org>
To: Julien Stephan <jstephan@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>,
 Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>,
 E Shattow <e@freeshell.de>, Neil Armstrong <neil.armstrong@linaro.org>,
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>,
 Johan Jonker <jbx6244@gmail.com>, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>,
 Guillaume La Roque <glaroque@baylibre.com>,
 Trevor Gamblin <tgamblin@baylibre.com>
Subject: Re: [PATCH v3 1/6] clk: spacemit: k3: add UFS reference clock
Message-ID: <20261211104315-GKC230918@kernel.org>
References: <20261211-k3-pico-itx-add-ufs-support-v3-0-5623243c47e6@baylibre.com>
 <20261211-k3-pico-itx-add-ufs-support-v3-1-5623243c47e6@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211-k3-pico-itx-add-ufs-support-v3-1-5623243c47e6@baylibre.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julien,

On 11:11 Fri 11 Dec     , Julien Stephan wrote:
> Based on upstream Linux:
>   8abba78dc0ee ("clk: spacemit: k3: Add UFS refclk clock")
> 
> CLK_APMU_UFS_REFCLK is defined in the K3 clock binding but not
> implemented, so any consumer referencing it fails to get the clock.
> 
> Add it as a fixed /2 factor of pll1_d64_38p4, giving the 19.2 MHz UFS
> reference clock.
> 
> Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
> Tested-by: Guillaume La Roque <glaroque@baylibre.com>
> Tested-by: Trevor Gamblin <tgamblin@baylibre.com>
> Signed-off-by: Julien Stephan <jstephan@baylibre.com>

You forget to collect my Reviewed-by tag, "b4 trailers -u" should help
you with this thing (as you already use b4)..

-- 
Yixun Lan (dlan)
