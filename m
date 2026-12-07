Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1601F606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CdBOhdF5;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MRrn5lBN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DA16C80D7A;
	Mon,  7 Dec 2026 16:18:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CFu535FsEOxY; Mon,  7 Dec 2026 16:18:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 171C780D5C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796660314;
	b=pZpZ2OmD02T+/qJGAx7ygcQO6W9G312LAexpG/7oVbcZP0Wm4WBfKP0mYd2+WHhRn6Mi
	 hbpTOkxnpjrc3C0eHjtcWE3ouzY0JC9GTh/oygE9PAVfzNLe0maPi+HVQXZr5uv/5R8Sm
	 Nu5G22ldHTs/ZKoX6wbTn0awmVRFbOdb9kgkjzQJ1ySzVm+tH/MMshuvcMf6AzjPlycab
	 +lefgPoHmbCczbYICodSsK4WVOg66El5jn+mLtZlMcE8J+a5w9eNkTWjZTLViEdyTVhM7
	 glhMioccRtKgk15BhW95kGZAKx2DjMWq/pLqPSPOsXS8d01J6oSkLFYQ5JkfAlmtI+g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796660314;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=gsX1u00Xf5OxhP3E0yc93d9s/jevZC9ppDAmrGrktlM=;
	b=fJUPCtmFSkiiE4KXTGmfmIUOAj9N5PxN6dMq7z6k6PuRS3PSk9/hbd3BfeLW+D94QuLB
	 q4zgXTYFgqsT/p9OA5I3VBrWxyQsAhYK5Y380CTRp4J/hx936NPMjcrTPjsfITLb7C80L
	 839k7SasuzmvZSHEAD+T+IPFZePxNGThV84SK0NGMYw9CthieuHdu0aZlw+ezjNovE3pV
	 jtrtcCcRLZPhktewE1rCMvLeZaKNdwJj5bGRO9VDrFNJi75W7o/oN/Fv1klAoZekRK36p
	 Wuwcj9LsXUIEO6EFctaNvwTvVZwMPyyAdLZmd+s0oOF1l8uXK7D9blVhvONUfQLbS9w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796660314;
	bh=gsX1u00Xf5OxhP3E0yc93d9s/jevZC9ppDAmrGrktlM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CdBOhdF53J/CEijzV59uhrys4q/cUkPCqp43sMp/qRRisU2Qd/BN/rMsMt5MxY51x
	 P9OIVv3Sj3dPQfBwXC8eDB21WwdZdlEKt9zVSAAXS1cGwsSmwypHnM5yNsPdTtcA+t
	 gJ5JLCuId91BJiIoQytsOUy4QruKd2lngUBKl9Gb/upZmU2q2SUzY2N7wPparv5KG3
	 1H58oMYr08baBlAykZ4ti7zi1pwB/e+Rf/XgogqsXN2nGqTW631QdEBQU8JOOvulTi
	 EuO43LERsRs1xSll0qiQNmPnjRleAhBDtQFmLRNtM9BCwApTl8qOg0ssZjJRlOxbU2
	 F3c7zMbHaoyig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 171C780D5C;
	Mon,  7 Dec 2026 16:18:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id CD778372
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:18:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C73BB406BB
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:18:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yjXxJSFJrYR5 for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:18:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B11DC406AB
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=MRrn5lBN
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B11DC406AB
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:18:30 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4a35a60499eso22375845e9.0
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:18:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796660308; x=1797265108;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gsX1u00Xf5OxhP3E0yc93d9s/jevZC9ppDAmrGrktlM=;
 b=MRrn5lBN08hiPhveEgGFsiPNVzViiHw4/L9Dx6e8VdWkTtu+hYuTOuyyo2n0mw13AX
 xA/jkMpgsofyVFsgpcnshX4BLYkItYlMoTFpTKXoObXSwWQS5Ub29falvZmk1NuXGpSf
 0lYxmu3rmz9skZZpJdBdtDP7K+e+mBL9g7EaOiFe9Buu7KFAqgvQ1wrOKO01fQfAZ6I/
 ax+z6QggAHdt9RbS+rTfOlTVm9KFqjlc9EZPZSpEQbLkLiGPlYpWrtk89Jxq1RNGsFG8
 rSpKGrDeDnddvAbubkUtifnLL/ItJxi624q+xJXMzMCoWb9ZZ5DYWVnUEW3OkhZfu4q0
 nHaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796660308; x=1797265108;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gsX1u00Xf5OxhP3E0yc93d9s/jevZC9ppDAmrGrktlM=;
 b=wlPjiZi1H1x+jy81u5gzgT+HvLLpJeELiJ9B12l6/UA8FQyCtD+dR5Tju9O7uvcEdH
 QWaqkDoGzc1sZkCShbQwIxcP08zW2wtEjZuir4l6YQbwoWF1rFQo0TEjLwMjvJnO5GSe
 k5BBRdyPAlcObz5Ebb3Mctuk+wwU4mnOZWlG4ZWJSJ6j1zuGQZ0EcUJq90uGWEOqU7du
 /eP7gYiUFfcpdlMgvj76dBTO3rzYd7WBngaMX51KVetztUbqPcFxRPBVptLxlOI+xIN4
 Tc904gK536PNisB4m0fCdo9S6nkrNu/QZGJJRp2DN+1seCUmVOL2rcnY3MdAvlytEZ6f
 F+sg==
X-Gm-Message-State: APuU4Z+zUpNmUxtfdpX/co6CQ9Hgt79bxplEfCGnSckCwt6LXMb21Ive
 zGLgRi19qJfdRiX/vzR6EZAD1E/8sEC3E8EN6PoIPKpHIMfIJa8NZT4uO0oUN++TzgE=
X-Gm-Gg: AZFdTZeSYq2kosKVhYBgLaUOphNAvBiyqmo5wHiOUc00C4ABrAKK+RlleSPtiIUsr1x
 1xkRf/UOBLsuXlFLBRQVN6GFQq39VT6q3YLqoKhwQZlVrQwC1pSqgn77mVsQv1EJC3oODl0eOdO
 MJwRaVlWs5fz0x9TPEZ0FsZ6ckh0ZLxTbe8NNzUQ3ItMiJmdoqzb4eLsUh6pDbrEjj/pTVoQuI6
 UF0XfYlZLsXP0kBaQXYMwWqJQHooXgZ8XXUvxNtqGyh6LeuI+QIskYl9Sdpqww5qoTe3LFTJnJZ
 z0ExgPXNpxrqbQLrXLwMh6sLxxqiWEH/IxgNJF845N35G9cFTGANZ7T+tyV0JOZE2Vub3cArVfj
 zVrxqS0+zyy7/DJEOER0wTfTdlHT8O4WinPzR/dmcIykr7N8rUspSDRtDj+c4aQesveoFIyQXV/
 1Ge/28qDoibI4pcFxcU0+/Gxt5mOrWUwPI+O6x6YwktEr2q3UbAYoUY0fGj5sZ2BSms+N1t/K6S
 5dMwTPOjkM62n8TbYZE+SvNvH3ewd7MX53QzfXvCnqxOnpp853/bTdwEuFedlOMldYpxfK0lgif
 u7mR/gxdicTuhXanjOE0gYIMP7OUgzQ27We5z+IFT70gnXgrhKmUQisvkD+bg8KUXiz/pgo9S1F
 6Ci6Xp2onl0jOkw8vvfeFFU9Lz6uRPV+QacRJAhK1edkd
X-Received: by 2002:a05:600d:82c1:b0:4bb:eed1:4c49 with SMTP id
 5b1f17b1804b1-4bbeed14c66mr225022985e9.15.1796660308304; 
 Mon, 07 Dec 2026 08:18:28 -0800 (PST)
Received: from [192.168.1.103] ([2a01:e0a:a2f:12b0:658c:929e:76f5:3d64])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe06edeb7sm688344255e9.11.2026.12.07.08.18.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:18:28 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Mon, 07 Dec 2026 17:18:55 +0100
Subject: [PATCH 1/6] clk: spacemit: k3: add UFS reference clock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-k3-pico-itx-add-ufs-support-v1-1-d806b6d2db00@baylibre.com>
References: <20261207-k3-pico-itx-add-ufs-support-v1-0-d806b6d2db00@baylibre.com>
In-Reply-To: <20261207-k3-pico-itx-add-ufs-support-v1-0-d806b6d2db00@baylibre.com>
To: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>
Cc: Lukasz Majewski <lukma@nabladev.com>, Yixun Lan <dlan@kernel.org>, 
 Tom Rini <trini@konsulko.com>, E Shattow <e@freeshell.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>, 
 Neha Malcom Francis <n-francis@ti.com>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Julien Stephan <jstephan@baylibre.com>
X-Mailer: b4 0.16.0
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

Based on upstream Linux:
  8abba78dc0ee ("clk: spacemit: k3: Add UFS refclk clock")

CLK_APMU_UFS_REFCLK is defined in the K3 clock binding but not
implemented, so any consumer referencing it fails to get the clock.

Add it as a fixed /2 factor of pll1_d64_38p4, giving the 19.2 MHz UFS reference clock.

Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
 drivers/clk/spacemit/clk-k3.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/clk/spacemit/clk-k3.c b/drivers/clk/spacemit/clk-k3.c
index f4f1bb7bf04..e5ff23ee687 100644
--- a/drivers/clk/spacemit/clk-k3.c
+++ b/drivers/clk/spacemit/clk-k3.c
@@ -1121,6 +1121,8 @@ CCU_MUX_DIV_GATE_FC_DEFINE(CLK_APMU_UFS_ACLK, ufs_aclk, ufs_aclk, ufs_aclk_paren
 			   APMU_UFS_CLK_RES_CTRL, 5, 3, BIT(8),
 			   2, 3, BIT(1), 0);
 
+CCU_FACTOR_DEFINE(CLK_APMU_UFS_REFCLK, ufs_refclk, ufs_refclk, "pll1_d64_38p4", 2, 1);
+
 static const char * const edp0_pclk_parents[] = {
 	"lcd_pxclk", "external_clk",
 };
@@ -1601,6 +1603,7 @@ static struct clk *k3_ccu_apmu_clks[] = {
 	&dsi4ln2_dpu_aclk.common.clk,
 	&dpu_aclk.common.clk,
 	&ufs_aclk.common.clk,
+	&ufs_refclk.common.clk,
 	&edp0_pxclk.common.clk,
 	&edp1_pxclk.common.clk,
 	&pciea_mstr_clk.common.clk,

-- 
2.56.0

