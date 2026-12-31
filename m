Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54002606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 01:56:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0ffwg/pL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R26KL8Av
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 881FA80882;
	Thu, 31 Dec 2026 01:56:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vQbf1j0TO_8F; Thu, 31 Dec 2026 01:56:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org AB5A780460
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798682194;
	b=iQelYibjMo5eH+423DehqRcMXal6xOO4QhnJBhH+c40KSkJyVPGMqTHJJat/H4hszao1
	 I2xxgZulGzoU2spMbdI6yxqir8Bzm5uca5vIzTz7fAosuiSpCIxd4wIptgOLnJqZaJwIX
	 AAfB0aJS9+Mjn2SZiKEZpcsjdZP5elRP4KQ8Ti/h9ht/l48aZnYeR4H/Un6f2NQjAxRJF
	 vFR1s/qJsH9lVKC8XMPFQjdZDlIzaa0VEh6vaglnBjm6ugKGjtyeurWi4pGS1ZzZhMIxF
	 I8KWq9TnSYTVdxY1vTuxk7UhPHw1OviUE7fPkqtBeo0Cwnv2BND1olTcxPo9QUptlAQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798682194;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=U/1L9RrnuFyYhLBJNBoFjC+Yt/FU98KlSXW672+Ipi4=;
	b=S5GizZp0ajcSPV4bV5WazCVw+n3SfBJ6Q+XgfpIz06zljT2KH/EWKDRAQYIEut0TKGcx
	 ChX0jAszUNEZRvQQ6XSghMf88tERHjAMk9euKahRRT1Wy2tC71cT9+ghIs7XOThvVIoV/
	 /PaKqwb70hifHVUHoWCkpHKX0KgkjW8IAsfc8w0VV8CZQOd50zlOOVNcNbSLw6RZkK5EG
	 9n23i/Amcl+QyF0hGOmVwl0DdrkGJkQg6TPRdyA+eFfV9HPDC0Ct9aWU8+lA4o7kaisOj
	 aNcnLGyA7FnOj0V++EgU0zRGbFCowf25eA+2QRJ42Ds7yXkQ+xZST9k3tH3wpty/ZZA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R26KL8Av;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798682194;
	bh=U/1L9RrnuFyYhLBJNBoFjC+Yt/FU98KlSXW672+Ipi4=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=0ffwg/pLrPpvAb0sk+8l7hICQnPIoS2p1FdJ0WDIKUSt8pgzp4ZnHbT2G86cHGYlA
	 P4Akjc7ixkDcDAtjBk/BqpcBKXwhkr0CWOZxL+c7QwPsTEZM5xRa48krH9jqT/N/CI
	 ZD86KgvpVqnLINsvHMdXfqojqQLfhKFYdZgigFzmRgRzPA1OQuSXZaI87nbtn3UnI4
	 qOlca8m0qREPRBE7VCLWo8I5ryvIimx91cEG/oTMZ07kVN/AgGImHj4e4+w/rURquq
	 ejQ31u3vwYMh2Zlp8WpcTWediSs7t9E/CqBEXkK/cxsNextxtiYbCHDq26DkZC8mW2
	 IaA22YeQkBXeg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AB5A780460;
	Thu, 31 Dec 2026 01:56:34 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B4F00E2E
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 01:56:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A6E0580B3D
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 01:56:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zvG_oIMg680C for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 01:56:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CBBE680882
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=R26KL8Av
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CBBE680882
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 01:56:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 88E8D41B5D;
 Thu, 31 Dec 2026 01:56:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A225E1F000DA;
 Thu, 31 Dec 2026 01:56:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798682191;
 bh=U/1L9RrnuFyYhLBJNBoFjC+Yt/FU98KlSXW672+Ipi4=;
 h=From:Subject:Date:To:Cc;
 b=R26KL8Av2VRri71Ti+0eh8ejZ/4tTspuPyx+7pNZuO3dkOiMvcY5626aHBiYdC283
 d7ZA3nhfuDTBapwuJvforplWoKOD6qQVg8zBrVh+ZypeZ4vRRQaWLh6Z+pDcBrKrJX
 m9E7smhhLG94NhjSTlrSSHJDgddXoDbCKRVV2bdiIBQBKfimOBDN+zTZc54q9nD2Cg
 CdD9tDMKSpX2s3SiLyTqEardMmlZD/+3RzbSNUPP9j/lLgP2542N0isFD693P409su
 r70cRhMGZn37n0LszpxEJeiWlin6a91kbqgvhm5HtvP/ZZUXuc4h4CCBrO+8TATs2B
 MwePWNpYnx2Kw==
From: Yixun Lan <dlan@kernel.org>
Subject: [PATCH v4 0/2] mmc: spacemit_sdhci: improve signal voltage
 settings
Date: Thu, 31 Dec 2026 01:56:18 +0000
Message-Id: <20261231-05-spacemit-sdhci-voltage-pinctrl-v4-0-c34aa16b7d32@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNQQrCMBCF4auUWTuQDkkhXkVcxHS0IzUNmbQIp
 Xc36vKDx/92UC7CCuduh8KbqCypwZ46iFNID0YZm4EMDT2RR+NQc4j8koo6TlFwW+Ya2jBLirX
 MaMka72w/uOChdXLhu7x/H5fr37renhzrNwzH8QEoHO4+hQAAAA==
X-Change-ID: 20261229-05-spacemit-sdhci-voltage-pinctrl-4240954165a9
To: u-boot-spacemit@groups.io, u-boot@lists.u-boot-project.org, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, 
 Anand Moon <linux.amoon@gmail.com>
Cc: Eric Chung <eric.chung@riscstar.com>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, Peng Fan <peng.fan@nxp.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Tom Rini <trini@konsulko.com>, 
 Dave Klotz <DaveWK225@protonmail.com>, E Shattow <e@freeshell.de>, 
 Guillaume La Roque <glaroque@baylibre.com>, Yixun Lan <dlan@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=894; i=dlan@kernel.org;
 h=from:subject:message-id; bh=w/5l7A83ZJ5wssdbMHx9HhyazU4rwIp9v/xQnfiqYwo=;
 b=owEB6QIW/ZANAwAKAaBK4fX0em49AcsmYgBrNbZKZdZj518xQ6u8kOy705eodzWlLsvC6LMZq
 fj+Aa5ty1SJAq8EAAEKAJkWIQS2ZyP/G9hnsy5YevSgSuH19HpuPQUCazW2ShsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI2NjcyM0ZGMUJEODY3QjMyRTU4N0FGNEEwNEFFMUY1RjQ3QTZFM0
 QACgkQoErh9fR6bj2KQxAAknYidRmR+FLxmOsfNY0nkulvP2g2NzKqgnm3fhslka6FNz5rMrzyR
 4nst0OISeDPcbfXl0KZVrVAHaZCmDA3Sj6ZNHll0lHuoh1kF9kYdb4NOWFOKcC1r5AIDTmpQO/e
 2HmKx8D2AksH6a3tUSg82ZQTkRS7PbHxN2n8lydAskk3AmnUgpeGP3e+OLXeaP89KodQcczgcEW
 nRHcii2eF/hes+Zoz75SDqhgop2geeFqyZz1Us4O0PaOr+BYJ7rszX8w4JTTs75XRoGOXWZanQj
 +cNYx1pTkG/0EKmBysKDp4cEtcBDLdqK75xt5BJ1iwVzx09xwVlMtkQTeXHk8RyXQJlZoKStoPZ
 LsSUV18owBv50lkAdsZO2cv9mzzsrx7nWKzfHrOlfNz7Czg3h3OlOmSQkpV5t6PEJYRaxAqaF7g
 CaPT1SOya56uQkvfBvy0xQryXEEaQ/Zm8kruI4pacJSB/qaWCqQmOY4nZD4jy86XDLJrm2cV2iZ
 1jN8q+FSt73evS85W1vMDoImPY5jahbCSO+yyW32Pt+hNf8aP8IE41j3QT27XQRKVjiSMhJnkq9
 SX5fAKu6bG21ksXKXig4xqQ/KJx4iLpbxy+fvfz6hcnyKZmdejIzSeYuOGFVmz49UhAcOaTVhoe
 Xy6fIz1BbW28r5W+Na9NKeHUpMXeZ8=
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These two patches try to improve the singla voltage switch in 
SpacemiT SDHCI driver, the original patch was sent from Anand
Moon.

Signed-off-by: Yixun Lan <dlan@kernel.org>
---
Changes in v4:
- drop unnecessary spacemit_sdhci_has_pinctrl_state() check
- drop duplicated error check in spacemit_sdhci_set_vqmmc_voltage() 
- Link to v3: https://patch.msgid.link/20261127103030.4647-9-linux.amoon@gmail.com

---
Anand Moon (2):
      mmc: spacemit_sdhci: Improve voltage switching diagnostics
      mmc: spacemit_sdhci: Select pinctrl state based on signal voltage

 drivers/mmc/spacemit_sdhci.c | 119 ++++++++++++++++++++++++++-----------------
 1 file changed, 73 insertions(+), 46 deletions(-)
---
base-commit: 6989781c876f1ed2d72609d1eb5cc62677dc5a2a
change-id: 20261229-05-spacemit-sdhci-voltage-pinctrl-4240954165a9

Best regards,
--  
Yixun Lan <dlan@kernel.org>

