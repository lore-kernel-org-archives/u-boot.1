Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9405B606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tzlSJnvT;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZYTXkaJq
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 72FD182124;
	Wed, 16 Dec 2026 12:30:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fgY98j42K46g; Wed, 16 Dec 2026 12:30:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7017082125
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797424257;
	b=YQGKstXyw/RjJxAdK+NuYShi2vYBkFrVVeFgYUhbzwAWVPdJgJ91QiU+57A+qM+yQYQg
	 SIGWbZnpsaIrgaMFYChAeV6iaJZUR3ZuB/ir0ycY6cVKdovgSfPANdpZKDB+yFl/TSyI3
	 bmDKNyhhK3e6KTcD35OkQymFUddN3xJrjlKBvPjDMOxI077j86r5aQMYRG0+81U8qqbtF
	 L49bNRFjp8LdxOw+FoTKrPhgPhS4E7to7+Vg3MW5nP6FgJIKzMOu3wIU8rmVPdc5wdaya
	 d4VacTiskS9+iyiGbaMRvR9TSQFWFG8l9uTrug7C65CAUvPDznwYnRcxkKjuiEvYvKA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797424257;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=rEx5sqKttLDFxszvpuxRUIXtoj9eVgWSkDUqx1JUPuY=;
	b=tMiwJRbnk2HMzBZNIMbXyIFhcAtsh4EvvJD55NYTYOX8V6+lVKBfvKRUIKbJKppVziXX
	 yNyxWMGQ/EmDl929v6v9fQCsbipgDeC3Xl3eX7BrCBjGfcTbMxz+RTAQ5/pKlF1cE8f/D
	 B7U+YVH+Yb+LNDvlMfU+XuEd7whOkR0+oDzl/kwlzAmckmZfL/CYA0l8kp/jjlB3opbz+
	 i+GkvYE9QLhcgnVeVXfvSOpHioTVk8XDvrK867BxdJ8v16VGruEnIqaY0udfiprjFrEFY
	 iQDCbxy3ZOHaNOz+ChBA/n/WzKvyR/I5WViG3lQpLHR9es2oV9htv9Tc5Tc6i677pjQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797424257;
	bh=rEx5sqKttLDFxszvpuxRUIXtoj9eVgWSkDUqx1JUPuY=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=tzlSJnvTqiueGLUkrtskNslH2LyV41S/vWyeN3p31B+vF+UL2UnzRMWeDEFRuDNus
	 U9AimEy5QHwLFNU/veE9nLgswez6akhMmpM+WSGbLYmlRsu4BGLM0p3dITk/g6T5tu
	 LkEwqIH6SKLS71JS36fS1u0y0ROCxVajXOESNxOyuLOjRwu7UssUhoex9Y426APdfy
	 dEmZekwNYCNNGWJIdltcCKyvE4OV4eFkIK+J3yl2yAfilPp10wFTiQ28e/nb9wI8/5
	 PbDmU+39zbOxEB24sFyu2Iim2/rlTrOf9odWKO2dxL6VHYXQN8+U349SklqjXMSRmu
	 d5J8AeHOLxitg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7017082125;
	Wed, 16 Dec 2026 12:30:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 324484AB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:30:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2400640BFB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:30:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3mgrptAcRETC for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:30:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DBBA94068D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=ZYTXkaJq
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DBBA94068D
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:30:54 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bc37c1b6deso18460465e9.3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:30:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797424252; x=1798029052;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=rEx5sqKttLDFxszvpuxRUIXtoj9eVgWSkDUqx1JUPuY=;
 b=ZYTXkaJqJZ56AroHQSlOiWI3wnWaaMlkzGN9eVa51ptkAMOs6sUcg7OAifskqLRbl/
 KInx8hg8spGNHIDr1Z3w8kxSQ8S9k8Or0W6gvxqw1a7Rilpp5gRWu9zl1ukumMu1VURa
 rhcKp8tBLtVtRVwwT5Fwhuxylexth6xR+z4B8xz/0zez5UAJfTs/HlbfRhdP1oS4O7bC
 tKIEdrFYewSsfwLnk3haP1T489xkt8Lyrbh0JOSQnhi9I340jZUGp57q+El9fa9ZsmmU
 Fv26WX3PDO3N/ALEf+eiDVPTZ/8fIC+oYVi+LtJyhfHM8C09l/xJKLDnsypXHlZtt7Or
 P2hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797424252; x=1798029052;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=rEx5sqKttLDFxszvpuxRUIXtoj9eVgWSkDUqx1JUPuY=;
 b=Ptp37oVZ2SK/7vuGpIDuJlWnWmp+vganEA4PvPj983qIG1MQ0qH8cW2jFtzDi6GGYV
 Fdi2R7gHBE6ZX7r5SA5hPwerSx3R+ssZdYIbs+mOmRd8u7JxuJThVDVyaAi9QnktY68P
 /5HVKrbti53++6OEEM5uk4W/gVc6mP+fANX5rV2mdp/Al1gxsPECdfuPIxba3J/66BbR
 DQP5nTQK6hjIsR/7Ng2dWOZjGJVuQ9gKR5YoXcJLBjlb47SJH9fwWP7gswquNal/RQqn
 pD2IgObpk6WUua49qNpmLn4rbxx2y5wxXQAghvXtLz8losEi+OxPW9rBSLB1PvqDlqgU
 NrSA==
X-Gm-Message-State: AB4q+uG2iOb3RPxE1gRGUpyCep/DzQbsrxAMA27wwNTPX8iBOIeI7X/y
 VXVpc+c7vrdfdb38XETFrDE3XQ9y83LmDND+IaLgfRP/AAiCutae1GxRhEKo/9tTkn0=
X-Gm-Gg: AZFdTZfzY/Z6cG3cbp/9uJmme2gva6wQCbSfinBKpJ41EIT6Op71szZadXxyM2XfcPW
 ROnG1dN8udGMekLqC4d/Rfj/EMa2ZEXj2Yje94jByWo6AdVY27WSOhZRj02nrzzWwKqWEtsY9Dn
 84sIZX2FRLGOIPy6IN7niyp3CEz9pYImazocMG83d7013NgFqcIh/RNWZYK5I0QGsjgUM/fVBtR
 XBaqUuqOMdlYoprnVJhxmBrOgmLhQt3LWS2y4ElevqWCusqcdBKJmbkfXnTorgbeuoUIPZpos3+
 nc9VBMlrQL4wfZXSnQa9ho11+CRlClH9+iOcMjaSaBAzvwM0wniVQu8xzJ63V4s6xlauTfJLSIv
 JkLX0+DG010l76NVEJjaigZd8mxfVdoS9wqLLthMFVkOkxC+IdMEf8qnpFeQNFdKF941UVKMapS
 vF99yhjPoUsTEI9JhyUL4Nl7sZ57QZ3F35LBZcHJmgXYg9kg6udu6mY9M3rVUG7/lNt2GxW9CDV
 VLdlHDJNbkZJTKago5z9L1iX7aOw1OlqOrAEyeDiI29KiNmm/fR5C8ebD6xalkez+L/5bAqFED6
 vRLFHtNn2XlC157Jsyj8ENusiidUE28zl89MuHBIOVP49kDqdbbopPPWCiLknTAn64oGIak5+pC
 Uqw==
X-Received: by 2002:a05:600d:6512:10b0:4bd:972f:d342 with SMTP id
 5b1f17b1804b1-4bd972fd68cmr11694615e9.16.1797424252021; 
 Wed, 16 Dec 2026 04:30:52 -0800 (PST)
Received: from localhost (82-67-228-18.subs.proxad.net. [82.67.228.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897b546fsm160880635e9.12.2026.12.16.04.30.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 04:30:51 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Subject: [PATCH v3 00/11] env: flash: Add env erase and enable it on R-Car
Date: Wed, 16 Dec 2026 13:30:37 +0100
Message-Id: <20261216-clegoffic-env-flash-erase-v3-0-50fb07d4d3f4@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAG2EImsC/42NzQ6CMBAGX8X07BraQiGefA/joT8L1CA1LTYSw
 rvb4sHEg/Gwh0m+nVlIQG8xkONuIR6jDdaNCfh+R3Qvxw7BmsSEFUzQdKAH7FzbWg04RmgHGXp
 ALwNCKUzDmZAotCDp/+6xtc/Nfb68OTzUFfWUhXnR2zA5P2/xSPPun06kUABt6rqWylBl8KTkP
 Fjl8aDdjeRUZB8ZZdUvGUuyxnAqOZdVadiXbF3XF7xnbi0kAQAA
X-Change-ID: 20261026-clegoffic-env-flash-erase-46d8326ae6c6
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Nobuhiro Iwamatsu <iwamatsu@nigauri.org>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 Johan Jonker <jbx6244@gmail.com>, Simon Glass <sjg@chromium.org>, 
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, 
 Bradley Morgan <bradley.morgan@linux.dev>
X-Mailer: b4 0.17-dev
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the missing erase operation to the flash environment driver and
enable env erase on all R-Car boards.
Also fix an RPC setup that made the R-Car X5H Cortex-M33 port hang with
some saved environments.

CMD_ERASEENV comes only with an environment driver that can erase.
The flash driver shares the sector erase and write with save and erase.
env_flash_load() no longer marks an erased copy active (it was before).

Patches 2 and 3 let the shared code test pointers instead of adding #ifdef
CONFIG_ENV_ADDR_REDUND blocks, which checkpatch.pl warns about:

  WARNING: Use 'if (IS_ENABLED(CONFIG...))' instead of '#if or #ifdef' where possible

While testing, the X5H Cortex-M33 port hung at "Flash:" once two environments
were saved.
The board code sets the PHYCNT HS bit, which is meant for DMA.
With HS set, some CPU reads of the HyperFlash never complete.
It was the reads that miss the RPC read cache at an address not aligned to 256
bytes.
The hang depends on where the variables fall in the saved environment.
Patches 10 and 11 clear HS and fix this issue.

Tested on the Ironhide board.
Patch 10 is only build-tested on the R-Car Gen3 boards that also use the
RPC HyperFlash driver. I don't have one to test.
An LLM was used to review the patches, set up the tests and chase the
RPC issue.

checkpatch.pl warns about long lines in patch 8/11, a boot log kept as
U-Boot prints it
It also warns about an unknown commit id in patch 10/11, a Linux commit

---
Changes in v3:
- Rebase on next for commit 45bbf7f9cc19 ("arm64: renesas: Disable SPI NOR
  on Renesas R-Car Gen3 Salvator-X(S) and ULCB"). Without it, env erase
  makes the Salvator-X(S) u-boot.img exceed its size limit.
  CI on v2: https://dev.azure.com/u-boot/u-boot/_build/results?buildId=13811
  CI on v3: https://dev.azure.com/u-boot/u-boot/_build/results?buildId=13849
- Link to v2: https://patch.msgid.link/20261125-clegoffic-env-flash-erase-v2-0-8d31a33a54d2@baylibre.com

Changes in v2:
- New patch: only offer CMD_ERASEENV with an env driver that can erase
- New patch: define env_ptr in every build
- New patch: define the redundant copy pointer in every build
- New patch: factor out the flash sector erase and write
- New patch: factor out the flag update of env_flash_load()
- New patch: drop end_addr and end_addr_new
- New patch: only mark a valid copy active in env_flash_load()
- New patch: clear the PHYCNT HS bit in the RPC HyperFlash driver
- New patch: do not set the PHYCNT HS bit in the R-Car X5H Cortex-M33
  board code
- Rework the flash erase operation on top of env_flash_rewrite_sect()
  and select ENV_SUPPORTS_ERASE with CMD_FLASH
- Drop the redundant copy and partial sector details from the erase
  commit message
- Enable CMD_ERASEENV once for all R-Car boards in renesas_rcar.config
  instead of in each Ironhide defconfig
- Drop the Assisted-by trailers
- Rebase on v2027.01-rc3
- Link to v1: https://patch.msgid.link/20261026-clegoffic-env-flash-erase-v1-0-18777abd1bde@baylibre.com

---
Clément Le Goffic (11):
      env: Kconfig: Only offer CMD_ERASEENV with an env driver that can erase
      env: flash: Define env_ptr in every build
      env: flash: Define the redundant copy pointer in every build
      env: flash: Factor out the sector erase and write
      env: flash: Add an erase operation
      env: flash: Factor out the flag update of env_flash_load()
      env: flash: Drop end_addr and end_addr_new
      env: flash: Only mark a valid copy active in env_flash_load()
      arm: renesas: Enable env erase command on all R-Car systems
      mtd: rpc: renesas: Clear the PHYCNT HS bit
      board: renesas: gen5-cm33: Do not set the PHYCNT HS bit

 board/renesas/common/gen5-cm33.c |   4 +-
 cmd/Kconfig                      |   1 +
 configs/renesas_rcar.config      |   1 +
 drivers/mtd/renesas_rpc_hf.c     |   3 +-
 env/Kconfig                      |  13 ++
 env/flash.c                      | 319 ++++++++++++++++++---------------------
 6 files changed, 170 insertions(+), 171 deletions(-)
---
base-commit: 673981ba9307e7b48ff1ee7882535c1cc86cf49a
change-id: 20261026-clegoffic-env-flash-erase-46d8326ae6c6

Best regards,
--  
Clément Le Goffic <clegoffic@baylibre.com>

