Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA98606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Eef0JWnU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XPfiLqSU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 054E560B8F;
	Thu, 17 Dec 2026 08:29:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NH4MKcMII8K1; Thu, 17 Dec 2026 08:29:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3D77A60B02
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797496146;
	b=RLJKUrEIbiNP1KwLIUvySaAMLAxxu4wl9fFEjdjVHkl8vOuF4l7owZ9u9ctwNBRSZVzA
	 extuNUatVLlzzmWJLodY2wnqDLErwXdTWj8lOt7YH4H0bJL7sspyxikZyYl2OTHqzqQDy
	 TvTS0BLrKiCVZHztmNbEQ3GXSN2PYV4llm0EYO/Yf+T4nX2+CZY7Y78Q+WOXF/2W93hXR
	 cVASfhpAIvL1zRXBgkjcz72DqLbw6Br/AcYrYdzPVKUSVoEge0nAtDwabUqM+ATcXNXPi
	 i0Sw53TOhrRkeccwsije7krtcLXzq7tbyH0ki2BV4d2frulN2zFQIlQ5Gz6Y3jMXCdw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797496146;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=rc9FqIyny500/+Rx2Rt0OESoejnbaIVyEX6IDjVB4Is=;
	b=Q9WUHG+cR32nNSg0msq1geWg8ZY5WibK4pM0r7NGmSbzO17eC1gq5dCnNOo1NVvBQZ9c
	 rMCanLEUMdN1R2RStLURjVIX4q5QSXbitwhHVRfXxU/L1VTG2h6x0zMB4IHP7FJLEmDI1
	 XW7hcw5BzbBf0d8axTG6mkJur79nj6IO/NQ6CPOA4eSiEmKSgtmlDFT7p9V3sRuskZdIg
	 ME4n8NRANevuUFWaZpe/j61JaMkIv8Mqrm0/b6A37zQB2QDFjpWUXhAuc9tC2ghbBIVB9
	 NcMq3JZS0Meheb9CGlQ4AQTnQ6X1YzC/Meve9ePccUs3c7q7f9ppbolVKyborSTWoXw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797496146;
	bh=rc9FqIyny500/+Rx2Rt0OESoejnbaIVyEX6IDjVB4Is=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Eef0JWnUNqGEtqMcluLnkBIsEC81TBv3QEAWsdda5wz+VBX81Ubgw8HM+FfKmF0Qn
	 cIca9PbPKKF9XXG+UjJV7I3I8UmNdSeAW4a4kYO5dZhp76D2Sym8uCtqwQA2QntuQh
	 77CmRC87iYrcUNDiOPJ8nCNaHmwmUCFeRYX3QnuBDfR5SsmZMVsZ4V3vfnS89NGGpE
	 ZS5B3zGLLDXMlEhzDoWgpKP0Td26hUDIHMUWx2/n/cKlFemgvlYR6FDs/j+aK3oe02
	 Dt3ZaFK03VO+05f8SQQNm/dojg6AotTYfuFBHBi2hHTrD4M4B30Y1l8GfPHxklEcY9
	 5y1jOuzl9fj6Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3D77A60B02;
	Thu, 17 Dec 2026 08:29:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 78E2A1A6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:29:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6A98E4042B
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:29:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2Q2lsbaA9rRS for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:29:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 932D1400BA
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=XPfiLqSU
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 932D1400BA
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:29:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EBDEB40E87;
 Thu, 17 Dec 2026 08:29:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F7A61F00936;
 Thu, 17 Dec 2026 08:28:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797496141;
 bh=rc9FqIyny500/+Rx2Rt0OESoejnbaIVyEX6IDjVB4Is=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=XPfiLqSUPgQCUisL8w+2OxTCOrfn/9ZqALtwFeHl28mWwdWV1+7FZdrIL2GcM5XIO
 +z2p8X7EoagHyIW83yoLPEakp97/18wy4F49cddxgLmRe2OL09Sj6ns+AB7vWMOld8
 npOluBXcVLDBEeGTL1Jqt7F2aTsV35O4mpyIkyANqKH5j93DMFwh/IY8Q0Ti8Fc8bH
 Jir6xsAJCzsJlEtSkGSf29CEBkriX69e2CVAZlqA8W5LBrRskdr09VOUriKcFYpA9x
 Z+w9DqrpsFbkPhN/LPeN6AYfoYNMhsVSMEKJYBq6ym2yzZKflmn//hbxuzEp2qkFZt
 sMxZTh0TucGTw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v12 2/7] arm: snapdragon: Disable MMU early before
 U-Boot reset vector
From: Sumit Garg <sumit.garg@kernel.org>
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>, 
 u-boot-qcom@groups.io, 
 Rayagonda Kokatanur <rayagonda.kokatanur@broadcom.com>, 
 Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Johan Jonker <jbx6244@gmail.com>, 
 Tien Fong Chee <tien.fong.chee@altera.com>, 
 Michael Srba <Michael.Srba@seznam.cz>, 
 Sumit Garg <sumit.garg@oss.qualcomm.com>, 
 Aswin Murugan <aswin.murugan@oss.qualcomm.com>, 
 Simon Glass <sjg@chromium.org>, 
 Hongyang Zhao <hongyang.zhao@thundersoft.com>, 
 Linus Walleij <linusw@kernel.org>
In-Reply-To: <20261202-snagboot-v12-2-ecff58506766@oss.qualcomm.com>
References: <20261202-snagboot-v12-0-ecff58506766@oss.qualcomm.com>
 <20261202-snagboot-v12-2-ecff58506766@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:58:44 +0530
Message-Id: <179749612461.26825.2141174677830455702.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2239;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=+hWXwWYgv9Acx8XF7bwjREHTCl/ZQiVSc3etT4sx3Pg=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKV59qH/GHar3lTX9po99TW14qNuk9u+0c8s3/3NNq+T
 HjSk/lSHaUsDGJcDLJiiiypX79N2yb0rzbU6gQPzBxWJpAhDFycAjCRy+qMDPeNJmQuP/YyQ0il
 91lvwI/N/tXbGJTK/54+zpvNNKupR4DhD++3CSlPtixLEU24o6jwRer+fIN/kvNmH5z7d3dIfnH
 OUW4A
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> When U-Boot is loaded by XBL in Snagboot mode, XBL leaves the MMU
> enabled with its own page tables. This causes stale TLB entries and
> incorrect memory mappings when U-Boot initializes its own MMU.
> 
> Disable the MMU and invalidate TLBs before branching to the
> reset vector. This ensures a clean MMU state for U-Boot initialization
> in Snagboot mode.
> 
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
>
> diff --git a/arch/arm/mach-snapdragon/include/mach/boot0.h b/arch/arm/mach-snapdragon/include/mach/boot0.h
> index c34627cf62c..0e199b973a9 100644
> --- a/arch/arm/mach-snapdragon/include/mach/boot0.h
> +++ b/arch/arm/mach-snapdragon/include/mach/boot0.h
> @@ -10,6 +10,8 @@
>  #include "msm8916_boot0.h"
>  #elif defined(CONFIG_QCOM_EL2_GUNYAH_EXIT_SUPPORT)
>  #include "gunyah_exit_boot0.h"
> +#elif defined(CONFIG_QCOM_BOOT0_SNAGBOOT_MODE)
> +#include "snagboot_boot0.h"
>  #else
>  	b	reset
>  #endif
> diff --git a/arch/arm/mach-snapdragon/include/mach/snagboot_boot0.h b/arch/arm/mach-snapdragon/include/mach/snagboot_boot0.h
> new file mode 100644
> index 00000000000..899a37092f8
> --- /dev/null
> +++ b/arch/arm/mach-snapdragon/include/mach/snagboot_boot0.h
> @@ -0,0 +1,27 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * Early MMU Disable for Snagboot Mode
> + *
> + * Disable MMU at the earliest possible point for EL3 entry.
> + * Snagboot mode always enters U-Boot at EL3.
> + *
> + * After disabling MMU, invalidate TLB to clear any stale entries that might
> + * cause issues when MMU is re-enabled later.
> + */
> +
> +	mrs	x0, CurrentEL
> +	cmp	x0, #(3 << 2)	/* Verify EL3 entry */
> +	b.ne	reset		/* Unexpected: not at EL3 */
> +
> +	/* Disable MMU at EL3 */
> +	mrs	x0, sctlr_el3
> +	bic	x0, x0, #1	/* Clear M bit (MMU enable) */
> +	bic	x0, x0, #(1 << 2)   /* Clear C bit (Dcache enable) */

Shouldn't the D-cache rather be cleaned before turning it off here? Otherwise any dirty
lines left by XBL (like the U-Boot image it just loaded) may be lost. Or does XBL
guarantee clean caches before jumping to U-Boot? If so, please mention that in a comment.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
