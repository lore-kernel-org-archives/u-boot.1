Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20F26606A31A
	for <u-boot@archiver.kernel.org>; Fri, 25 Dec 2026 07:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=w/qPpZj4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGHsp2Ft
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EA79880E5E;
	Fri, 25 Dec 2026 07:53:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aAyEJCnRS1ED; Fri, 25 Dec 2026 07:53:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 277D480E27
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798185201;
	b=FNClhyQHmNN6kx2EG0T0IQp5Po0v68fLZ64uSDCXDBQ6sWbOFHrKlBigCgGbFXF5ZDim
	 Fq4YDTRCXOHkNF6JHqIg9B5Y/q8yOe++gAA6cRzO/0tkCv62AeewkYl3REQyyJrttwXfE
	 5VF5uyP8lMQq5EQOrj9nJmMma4VjZ04fvvAB1RoNd2XrW68f8/oibeNB9tJyCCdi7IyCP
	 mmQw0hwM/2tM94oaWaMXMgMPOwtTHjfhCbAymPJHm1iyO7g74J/XCC1vKwgGSWWTAakmO
	 w1mVrMHupZrv12lCKvTWUMnOlzlw1+bDyzC4T3brAMHon4ClxPG2PORbPCAOE6+h9iQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798185201;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=fNpho7nS60D2iZHyiY3rJJyMcR0ByrN5sbk/2k6BLlE=;
	b=l8cqi10tpA3LSS71IesufiJCotI7wQxTGrYw2bbuQ9Py8s3kHP+QYItFXddvk1VofSg4
	 YjKeJq0jZBowlfqu9nDI06kVbmdAMVh93C+hkkeTBIxBikgZbyf6QuFfg8uZe88MHz3Hc
	 HBthjXSWeno7zpw+5ld0M5FlU4yQfIap/LtwMZ8OtCaWKBK6xpZy3YYAqhv2wkdenYqIk
	 xnuaI5/izK3vReHi4tXvZFNLDkEZDtjGziSd1opIS5tsYb557m4zwDh4aU6FthtRMQrey
	 /GdMhsdW9gUwpVfS6kkkWwo/pQQrYtHH7OqWgMsfMrvY3+tVZi7mS9Im079MnE+wNLg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798185201;
	bh=fNpho7nS60D2iZHyiY3rJJyMcR0ByrN5sbk/2k6BLlE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=w/qPpZj4yT8D+aaYB2n10YoSb4Poiudyp9oNb3xgK/jGbzbSEphOk+DWH53YobYi7
	 x+fMABqd2RnHWYCv1PS2hWwnINU2alUl3y7yGYOS1dPYVNECmO++173fz+E8mLpfU0
	 DKI4UUbcXVWDzkTNXBFwhVscV/7wTpXNOJiH0FOZ7nuLdyVJkzn1Qr13Nf/lCAelsk
	 l+/pQ9F1gWnVr/+3mDs9ajcWC5FhaJVWCMBRzkus9wcfludnQ060YNQPjUhJDXtrTK
	 HccuZ09yIu/KRBp4MI2/6510AqF1QZy/kZ5LQ6oBccQlM0nq18+1voVWFJ7zeHeNdW
	 GEJQavyHE1xzA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 277D480E27;
	Fri, 25 Dec 2026 07:53:21 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 95F053A4
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 07:53:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 83EB24074A
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 07:53:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3HNii6Kg0ASB for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 07:53:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8BDB2406B2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=QGHsp2Ft
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8BDB2406B2
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 07:53:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 477C360E36;
 Fri, 25 Dec 2026 07:53:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0B931F000DA;
 Fri, 25 Dec 2026 07:53:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798185196;
 bh=fNpho7nS60D2iZHyiY3rJJyMcR0ByrN5sbk/2k6BLlE=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=QGHsp2Fta2gbc9z/GLUuRoL55nPIJ8eKDNMui5rFI1Vduh5wAUEDdagx3md0vF8jx
 8M27tCyTd2le0VhbdwG1H0l72Ora9xvfW1ww+6x7wGyW95lxCEYz99VMm/Cq22nmUR
 Ve5W19rM+t/j5S+BavMpFM5Uj0K090uYxkuyoneI96GgPscHE2/L9jPVrc4W9NLBgU
 +Yn3NioTpUq1oD6cZA8p+Mnm9DRLszF/4ATKTjlCUYNGdf92/xrj08/J8OZ/9P0RWR
 BHdaPw0Bro4CCY81Oy7y+yie5Y9W/GiIUdkirPLGmOfv033rjuWSE9koFocUGFIxw3
 yefKTICIVbv1Q==
From: Yixun Lan <dlan@kernel.org>
Date: Fri, 25 Dec 2026 15:52:28 +0800
Subject: [PATCH 2/6] riscv: dts: spacemit: k3: Set CD pin bias
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-05-spacemit-sdhci-com260-v1-2-76fd472c3536@kernel.org>
References: <20261225-05-spacemit-sdhci-com260-v1-0-76fd472c3536@kernel.org>
In-Reply-To: <20261225-05-spacemit-sdhci-com260-v1-0-76fd472c3536@kernel.org>
To: u-boot@lists.u-boot-project.org
Cc: Yao Zi <me@ziyao.cc>, Tim Ouyang <tim609@andestech.com>, 
 Leo Liang <leo.liang@sifive.com>, Tom Rini <trini@konsulko.com>, 
 Guillaume La Roque <glaroque@baylibre.com>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, 
 Julien Stephan <jstephan@baylibre.com>, E Shattow <e@freeshell.de>, 
 Yixun Lan <dlan@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=897; i=dlan@kernel.org;
 h=from:subject:message-id; bh=RTt5hs/Qa8vOUC2MlZoLjmsnfwnQM1s7j5RDr/ZRPoY=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrLiDUpQGamFv65P6FDN+nT3SXv+7EBzhX97CO8
 bJsdqCDrQGJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCay4g1BsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+1FtxAAnmF5NjCXMvpw7uzAeVp9YIWrlcFijE3jUAKIRKUVZJDXkBqBK1jOo
 NiecmPPpSsozQR7XK9awurY5q3F4e5JgvHwy6fAXJmn4DBFEBsLtI6wRjelAyQKUyyuGgdAbOPP
 L05K8EYNGmw5GUe9CYiJbNW2Nd6is5hX0qHoS2NzLtRv2bsH4ggWaBE2UYmpziag1uGdXjxLIcZ
 o3ObmP6qngqQ27AI6KpdevKh4uhBv5AvPa0PoztigTKhgysUr1F4cpLK6HbzGX9hFkuZzqk9A8u
 F2iKokhFnKF8WPRLfnk1HTMGYW9eexQj86tdW38i3n0XcQR4xkplYi/kP9e99PMTmT8TYEtd3PH
 ilZP0Hc0RYPFwz9WwyFsHAEh4HjVAtXfLMoTzkX0YwEl3UIBgXGHpEED70EH7UBPrZkWZ2V9a0U
 5GRYCH5fAzTEzGd2U3IVgvah6dXZhwOs1/6gBco448No93ZYgQ0FTefldg4uNun//sxtl6KYbfO
 ZvcGmmDWXBCloM0h/APJ3xF0VCg3dCCAMc7WxN2FWVS2GuoAKB668FtOjzAxI9HLRFAuLR3Fyy4
 FiXltS0PxJ6uWwccWoqVt1DPoLSFC40/wpyX0yXIpAK22KqCVrnd3CuEmskJIUVxXbmxOpknpKG
 xH2Aw/+OYJOup03OTHCc4Q1hL8j/iE=
X-Developer-Key: i=dlan@kernel.org; a=openpgp;
 fpr=50B03A1A5CBCD33576EF8CD7920C0DBCAABEFD55
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For CoM260-IFX board, In order to make the Card detect function
work properly, the CD pin need to be configured as PULL UP.

Based on upstream Linux:
   aecfbc28a701 ("riscv: dts: spacemit: k3: Set CD pin bias")

Signed-off-by: Yixun Lan <dlan@kernel.org>
---
 arch/riscv/dts/k3-com260-ifx-u-boot.dtsi | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/riscv/dts/k3-com260-ifx-u-boot.dtsi b/arch/riscv/dts/k3-com260-ifx-u-boot.dtsi
index a456f367589..51f3a4f1430 100644
--- a/arch/riscv/dts/k3-com260-ifx-u-boot.dtsi
+++ b/arch/riscv/dts/k3-com260-ifx-u-boot.dtsi
@@ -35,4 +35,9 @@
 	};
 };
 
+/* https://lore.kernel.org/all/20261125-09-k3-dt-minor-misc-v1-4-dd887a8eb326@kernel.org/
+ * riscv: dts: spacemit: k3: Set CD pin bias
+ */
+&sdhci0 { cd-gpios = <&gpio K3_GPIO(4) (GPIO_ACTIVE_HIGH | GPIO_PULL_UP)>; };
+
 &ufshc { status = "okay"; };

-- 
2.56.1

