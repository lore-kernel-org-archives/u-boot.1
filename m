Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ADDC606A31A
	for <u-boot@archiver.kernel.org>; Fri, 25 Dec 2026 07:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CQsXCkba;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iX0iGHWP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 54C3560726;
	Fri, 25 Dec 2026 07:53:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QFZip_spnYht; Fri, 25 Dec 2026 07:53:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 73ABD60640
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798185195;
	b=Kx7k5X+e0gM/vHnXjdaiRW0vb3SS9/TvNdJ/DUGBF31j5T1hAGlDsfsrKqdG1t8Ds/YE
	 Yi3tRF8JegC7KZVj/AlxKVkj2z/1g+RXVRoYW1mmQcf0ExTVpkjxx++BzKb0q+BSombFS
	 ViwRyfGmt1TSw40x6crSHGYX0HlAmCpAMs5Suk6LmrXkNrE8YP4SzJEPMk1ixNsG8FxOu
	 6GkGPYkeWDuU6mo8v7O7kI3fYs86oXFw4RIOPiXlO8jDgLLCtyZ2BFPs9zqWnz/EjBhlq
	 yovzzNGr1g+v+VgztRPMxw742YKMtkDog0Ss+bT8LW3QZ5KNThqDkkYgx26nynCCjUw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798185195;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=gTf8lJPe1dETB20uN3IrErro5y7c4jqalByL7prf07k=;
	b=MTt5MvlsfIWYqvz9o+jluExrOLdj/PWDVx3ow8wdaDppwUIIrviK0rTsDnxofnPuvuuI
	 CWZkU90QW8xbt3MY8xY9SrvpszXENU8ipDX1uDRAFGkXfm5lzi0M8FM1VowkeZZNbLOAg
	 5fWu0tP/8Bt+jSqYnaFqRjqj3TvnvQT2s3mTa1ZyeADhR919hYH6dQFaGnS3gqnxHWw7B
	 tgMJQjJlN0/1paTKGvcSG4Kcn/namMRmOXNG0e2ARXK1kJyyyQHJL9iY+GtzJdFjPohc1
	 f+ohSviAKJe/ZGbjlSkDvqPPNnCNZgxUSuZHwSYnOttYBDuLQtJYsHnW1Xn5eYJ7lXQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798185195;
	bh=gTf8lJPe1dETB20uN3IrErro5y7c4jqalByL7prf07k=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=CQsXCkba25aKSr6TIBBLBJp1GO2nL/V7WXEuFm6gmTxuEKWfH640Uh4rhwzhV1hkG
	 kZUamttnXAw8HR60qinvFsKUITUdOZ3e/kjrHHLx0IUEl+0mccf6OiUVNj8Is8J4o4
	 NJjwP9FOOYhv/r60+m1cVTm6vG1uov20HtvYjq/yzM7fV5MSZwASn9StrbrebFpqoM
	 0lFd6t9Dc4C1MX639uMPhvzjiHpv3ecdAIJiPb/un9iZBZAc/05IoB7I76n9WpYXQl
	 APo3cvdyeZc4ar+wPU+wJlaMj3JSMCGCKDTcOjwaF9ngXAVr1g8KcG2Cmnf/MvqJow
	 PL+nAc8905MZA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 73ABD60640;
	Fri, 25 Dec 2026 07:53:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C01843A4
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 07:53:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B157080E27
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 07:53:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UbVjk9EfPi0k for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 07:53:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C0E1880E25
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=iX0iGHWP
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C0E1880E25
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 07:53:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0DE32436F3;
 Fri, 25 Dec 2026 07:53:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05F8A1F000D9;
 Fri, 25 Dec 2026 07:53:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798185190;
 bh=gTf8lJPe1dETB20uN3IrErro5y7c4jqalByL7prf07k=;
 h=From:Subject:Date:To:Cc;
 b=iX0iGHWPA5zPuomnHSnKrt7KlIwQL0PCbYzSDicfH6z1qY8JnCl9FEw+fNpRbAUqf
 RieE4WzKYzh+regpNaDqXmWQNiUq4k7Zmr0/PY66RPxoANHT844z2uP0GL70j9fYux
 N8mk2BNjU6+l7f5gkPv2nnN6FKepQ5/JVeknUGHDsyMEW1QCvUYMuY58TcfzP29EbN
 GMlfmSOh7QDKzvvtKCHffwoYZGKswxoEfKHWTyW7+poKdhEYIHMcoyZBC53CyvKa/7
 27leRaF1jBJ2upBDJthrrD/cyivkfww+EGqFJg6269XF8IYT77agbN2sF7ja+WDkok
 vRvkwV5OFoCLQ==
From: Yixun Lan <dlan@kernel.org>
Subject: [PATCH 0/6] riscv: spacemit: k3: add Micro SD support for CoM260
Date: Fri, 25 Dec 2026 15:52:26 +0800
Message-Id: <20261225-05-spacemit-sdhci-com260-v1-0-76fd472c3536@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQoCMQxA4asMWRtIIy3iVcRFTaMTYX5oZkQY5
 u5WXX6L9zZwraYO526Dqi9zm8aGcOhA+jw+FK00AxOnwHxEiuhzFh1sQS+9GMo0cCKkQFkknUp
 MEVo+V73b+7e+XP/29fZUWb4/2PcPtnEPwnwAAAA=
X-Change-ID: 20261223-05-spacemit-sdhci-com260-010acc68d565
To: u-boot@lists.u-boot-project.org
Cc: Yao Zi <me@ziyao.cc>, Tim Ouyang <tim609@andestech.com>, 
 Leo Liang <leo.liang@sifive.com>, Tom Rini <trini@konsulko.com>, 
 Guillaume La Roque <glaroque@baylibre.com>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, 
 Julien Stephan <jstephan@baylibre.com>, E Shattow <e@freeshell.de>, 
 Yixun Lan <dlan@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1638; i=dlan@kernel.org;
 h=from:subject:message-id; bh=IbHnuG2meYxo0TUphOkYTD+/PAadG1pPBnbvkxtVmFo=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrLiDO3oRc4EfRjOrFBfM77BFDWlC5K3p+r41UA
 /tCsVchXKeJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCay4gzhsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+0gRw/9FxJYC7qecAmFhm08+M17fCMlUwfYRlE6Spnx415rBROWADqkGVop2
 CPKSA54zWkODYIpAgZApi9/EV3GkoSkDPeru8A9uUcb2aHHWXuHMuFy5NNYRlkoUC2W5R2zXTCk
 hJWqusEF9dmTK+S5cm0n2ityWbVJRYttViKnhp/lpB6YPR2lyR4Y6JVwUkj/rwb8XEtq4Y6ZHEC
 lReq8H1uJDNLPOA4Q+iTP5HtyUVNzO9v4nOolbyof+LblrK+3eJi6Hdg7A/oyllWaMbkkrcUVUs
 edbEwosXlZw93OsCT+ThfE9/l7CsLubr7xsnUvgj8MWOcpayQbqket9snOpJcDBvtldNNSokXpG
 HxJ4vtxLOkXgp6l844aRkaArMOlPrly0mGbLAsiSD5v6wX7raZM3n8JMEKFT10wRwOc8RXemovB
 6PgshTb048Zr1NsB2913WTf/dhYyf8kGdv3GNRHncCHFbUuMagB5KjE3ZuCyTtR1ar3G3cvNQXL
 ky0eQDniT2kEXVK5Z2Ht/CS3XMtJGXpmU38dU+2FtyQFUEW4HweK3aBYjc0j9WWDD1qDxhjwaSM
 zVMHoD+Sq4nz+ta7w/iQwdRuab/gjp7GXNuY2x59G7TcJxmmWSnkrHoKJsO0GvwyIbLO8EB5IaB
 +QPHkLE3CAWt0v3K0ZZm/tnyLD18j0=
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds MMC/SD support for spacemit K3 SoC,
and enable Micro SD card in CoM260-IFX board.

  I've only tested using SD card on CoM260 board, it
should also work for eMMC device, but no board avaible
in mainline for testing.
  I've not enabled UHS and ADAM in SPL mode, which is
not working stably, will iterate and address it in a
separate thread.
  The last patch try to switch default dts for CoM260-IFX
board, which is provided for completeness, so people could
test this series easily. I have no inention to push this
patch to mainline, instead should we follow multi dtb approach.

  This series was tested on top of patch 8,9 in [1] and [2].

Link: https://lore.kernel.org/all/20261127103030.4647-1-linux.amoon@gmail.com/ [1]
Link: https://patch.msgid.link/20261223-05-spacemit-sdhci-misc-fix-v2-0-613bedf1a101@kernel.org [2]
Signed-off-by: Yixun Lan <dlan@kernel.org>
---
Yixun Lan (6):
      riscv: dts: spacemit: k3: enable SD card
      riscv: dts: spacemit: k3: Set CD pin bias
      configs: spacemit: reorder via savedefconfig
      configs: spacemit: spl: set custom malloc buffer
      configs: spacemit: k3: enable mmc
      configs: spacemit: k3: default to use CoM260

 arch/riscv/dts/k3-com260-ifx-u-boot.dtsi |  5 +++++
 arch/riscv/dts/spacemit-k3-u-boot.dtsi   | 17 +++++++++++++++++
 configs/spacemit_k3_defconfig            | 22 ++++++++++++++++++++--
 3 files changed, 42 insertions(+), 2 deletions(-)
---
base-commit: 54433db3c81b8c7f306e00521201cdc7ea4a0cf1
change-id: 20261223-05-spacemit-sdhci-com260-010acc68d565

Best regards,
--  
Yixun Lan <dlan@kernel.org>

