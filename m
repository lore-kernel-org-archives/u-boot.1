Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9DE5606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:33:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=oKiNyx7X;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DwWIcSln
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 98BF541146;
	Thu, 17 Dec 2026 13:33:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RvKuSYZJFQNJ; Thu, 17 Dec 2026 13:33:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F0D2F411C0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514416;
	b=XQNeknVyDUH4tx1cvN8dzpLnqI6xXireyEulILQsB3tPzxOeeSqWO5ngiuXi2bOaR31P
	 6re85Vdyyt2nERMULLvKcSzBV2nP6MleqQbkHxe8AzCLr60cUULQcSBsHYltPYwmXWcdF
	 hdcDYMm3rug5LT5+LJ2P8eWxQQ+j51bJnscStjaWZbFvEcfnjm4wV6IrFmpQBt8zeiyqL
	 59bVqfhX1LqkOSDgjIkVqoNK3r9LcoU1ewA+Olqnd4iv85ONWUVACa9AGoBOZDVSaaYg6
	 IWmq6AeJepKDTt5zxMQZtp2B+IYzUnBvds/+3LObJATSe8hpZ6aa9WsjRYfS86Bknpg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514416;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=6RLaxBl/LOmMxocay6Z+qwX3DdCTVLcEhURJSIsEduE=;
	b=Rv6Qmw8kz12qvmINsWDfH+0XuXuJ9OEoIngsRxvzB/ywcStWsJG7jplLvJ80VGdmbNF9
	 bOnEvXhor22dRD87x8eIyIgk0J5E3aywBiVWd4U6bFtX6Q3HdDqYSwTgefPrvslK229kN
	 yxqLZ58UW/ybrfsNOgHm1Hll2/LM1ikW1H+kUMEsLNMXKFu0lNpt+uR1zfw4LI4SSrjzy
	 e/qfjbTKRINmtq5oEeJEOJS6Xx6bOdB5ggoDYuPS9YVEGyFyVSYGaoZjvmRBtBtwXyJqu
	 mF7Xg1o2sp4i1IZJtXQkU2S/xaIDTbcfeBVEUx7sWGGtkFfoAoAKZTCm7xWqYjIILYg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DwWIcSln;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514416;
	bh=6RLaxBl/LOmMxocay6Z+qwX3DdCTVLcEhURJSIsEduE=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=oKiNyx7XBPYnGa76ybq2HVQtwDFFLN150Mp89+UwJ1E5xiG9ifo7aLqCiR1vWXgdz
	 g+AxFUfvFefbZa/LBcgcnPHjQ8mllGdvEhSIk/i7dWLxxtKjY1XhHK8Iv5bHwFHUZ2
	 RstzqH777hgzoddLemNxHqKflUvRbJkrMDmMvxibyXAvAt0j6SxpUFN25n3+Cprn1A
	 yf6egmvlD+7CUij990KEi3XANWvieomGyDQ+FeIXGBgBcCA1+X8wheSyt+aVyMfDK9
	 4CQCvm3AsjIQDh2spnzqDHChXsg4bZDDryh82Rq1vuxWLTUGeGPqU8cnbHzKje4U71
	 +a5oA31soDJ/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F0D2F411C0;
	Thu, 17 Dec 2026 13:33:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id ED254E5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 11:03:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DF9DB40C58
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 11:03:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UgUN99IeyKbz for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 11:03:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C3DEA40A92
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=devnull+me.fromdisposition.org@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=DwWIcSln
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C3DEA40A92
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 11:03:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EEEF16136F;
 Thu, 17 Dec 2026 11:03:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 125271F01566;
 Thu, 17 Dec 2026 11:03:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797505395;
 bh=6RLaxBl/LOmMxocay6Z+qwX3DdCTVLcEhURJSIsEduE=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=DwWIcSln3oWDOUMU//YY3yHUaYovhBRJqbQ6v4gKdLdxi4OfYOpzX1zH8lyEwC55c
 YkTbJkkxBpP7wRcbUJbIlrHou/GVtKMj0tPF0VAD98voQ90Bfx1Toy/v8aIZlwBepv
 OAP+GEJKyzb8crHWemH5HJlfbEjQfCTmcnT154MbauWsszo8n2JcrCnoXvN9VrpatC
 ogJ+mMme1R4V8xnfPaeJXTUVXu45VH7KyPPynXvgiE1B9PXQXNEKyYBNO2vCw6kLjz
 vCu6SuI95+MM8gSzBWkEuXr950rLvX+2VS/Kv4aEqOjGNitFCt/ES+Tort4uZTosIW
 P1vTs+x4aXUMg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 6736554BD5;
 Thu, 17 Dec 2026 11:03:14 +0000 (UTC)
From: Demeter Barna via B4 Relay <devnull+me.fromdisposition.org@kernel.org>
Subject: [PATCH v2 0/8] Qualcomm SM8350 support
Date: Thu, 17 Dec 2026 11:03:07 +0000
Message-Id: <20261217-sm8350-support-v2-0-a373a674ff46@fromdisposition.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOyw6CMBBFf8XM2hr64OXK/zAslBYYE2gzU4iG8
 O8WXLs8yb3n3hXYETqG62kFcgsy+imBOp+gHR5T7wTaxKAyVUgpjeCx0nkmeA7BUxS1slVrdVU
 orSGVArkO34fw3vyY5+fLtXG37IkBOXr6HIuL3HN/5YsUmTDSqFJ2eW1Kc+vIjxY5eMaYnl489
 dBs2/YFtplsgMgAAAA=
X-Change-ID: 20261114-sm8350-support-92d8cd386233
To: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io
Cc: Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>, 
 Biswapriyo Nath <nathbappai@gmail.com>, 
 Vitalii Skorkin <nikroks@mainlining.org>, 
 Erikas Bitovtas <xerikasxx@gmail.com>, Johan Jonker <jbx6244@gmail.com>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>, 
 Federico Amedeo Izzo <federico@izzo.pro>, 
 Michael Srba <Michael.Srba@seznam.cz>, 
 Quentin Schulz <quentin.schulz@cherry.de>, David Heidelberg <david@ixit.cz>, 
 Linus Walleij <linusw@kernel.org>, Demeter Barna <me@fromdisposition.org>, 
 Sumit Garg <sumit.garg@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797505403; l=2696;
 i=me@fromdisposition.org; s=20261012; h=from:subject:message-id;
 bh=6TLjd6NHG0MOr+mGoBxH/e6ZRuj4qq2ElRtC83lHQuA=;
 b=AgK8PJkNQocvXJ7tMCElDZrm4xiPOhtHioZaWbW9al6AhhpVytioXKP2UQ/qIllBimOKRv0CQ
 WL+fM3pW1rtCEt1jXo2ft7ea5z76o3OpaJFsMbOqQ4nGaHm/QK4riEk
X-Developer-Key: i=me@fromdisposition.org; a=ed25519;
 pk=S0QFlGq1BQEaAtPPdAH8YKEOXMeRuSkTgctXuvtU+1Y=
X-Endpoint-Received: by B4 Relay for me@fromdisposition.org/20261012 with
 auth_id=1163
X-Original-From: Demeter Barna <me@fromdisposition.org>
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:32:37 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: me@fromdisposition.org
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This adds the Qualcomm SM8350 (Snapdragon 888) to the generic Qualcomm
target. It is based on next.

Patches 1-2 add the GCC and pinctrl drivers, limited to what U-Boot
drives: the QUP wrappers, UFS, the primary USB controller and SDCC2.
Patches 3-7 add the SM8350 and PM8350 entries to existing drivers, and
patch 8 enables the new drivers in qcom_defconfig. The data come from
Linux v7.4-rc1.

Tested on the Razer Edge 5G, chainloaded from its ABL: the console on
the splash framebuffer, UFS (HS-G3, two lanes), USB fastboot and the
volume-up key work, the SD host probes (no card tried), and Linux boots
through bootmgr and systemd-boot.

That ABL takes only boot image header v3 and resets on the Image
text_offset of a qcom_defconfig build, so the test builds set
CONFIG_TEXT_BASE=0x80000000 and carry the board DT, much as the patch
"board: qualcomm: add Moto G10 configuration and boot instructions" on
the list describes. The board DT is not in Linux yet; sm8350-hdk builds,
but I have no HDK to run it on.

---
Changes in v2:
- clk: qcom: sm8350: use GATE_CLK_POLLED() and BIT()
- clk: qcom: sm8350: fix the license
- Drop the interconnect driver, applied
- Rebase on next
- Pick up Reviewed-by tags
- Link to v1: https://patch.msgid.link/20261114-sm8350-support-v1-0-414271f59474@fromdisposition.org

---
Demeter Barna (8):
      clk: qcom: Add SM8350 GCC driver
      pinctrl: qcom: Add SM8350 pinctrl driver
      clk: qcom: sm8350: enable shared RPMH clock driver
      gpio: qcom_spmi_gpio: add qcom,pm8350-gpio
      iommu: qcom-hyp-smmu: Add SM8350 compatible
      power: regulator: qcom-rpmh: add PM8350 support
      phy: qcom: Add SM8350 to QMP UFS PHY driver
      qcom_defconfig: Enable SM8350 GCC and interconnect

 configs/qcom_defconfig                        |   2 +
 drivers/clk/qcom/Kconfig                      |   9 +
 drivers/clk/qcom/Makefile                     |   1 +
 drivers/clk/qcom/clock-rpmh.c                 |   1 +
 drivers/clk/qcom/clock-sm8350.c               | 281 ++++++++++++++++++++++++++
 drivers/gpio/qcom_spmi_gpio.c                 |   1 +
 drivers/iommu/qcom-hyp-smmu.c                 |   1 +
 drivers/phy/qcom/phy-qcom-qmp-ufs.c           |   1 +
 drivers/pinctrl/qcom/Kconfig                  |   8 +
 drivers/pinctrl/qcom/Makefile                 |   1 +
 drivers/pinctrl/qcom/pinctrl-sm8350.c         | 101 +++++++++
 drivers/power/regulator/qcom-rpmh-regulator.c |  30 +++
 12 files changed, 437 insertions(+)
---
base-commit: b931b651a1f0af844c8045fb6eb35c8e34c04630
change-id: 20261114-sm8350-support-92d8cd386233

Best regards,
--  
Demeter Barna <me@fromdisposition.org>


