Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0BFA606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 06:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=twkd+n5q;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=urYu+hJQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7F9BC606F6;
	Tue, 15 Dec 2026 06:58:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bSJEk7ncPHYV; Tue, 15 Dec 2026 06:58:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E4E1360649
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797317914;
	b=on7QFwRnYmIDQjz+bKY03wx1/NQWNkEsUDhLhao95MoBy9V+lq3YxVBtV+JBEnfQpn/M
	 UdRTSd1SJOBhQ3oiEib0bi0olPuIzX3E4LLcN4lTRGH1bA+XAxLipvSZgatTNAej0Uxhn
	 aY2N6XHfHORBd+xdqUz8dXPeUFNltPQp1vwU9/soefXalr9mmj5Yrr/RKDH0WuvsL7yoo
	 djRYPAnyN9Q3Acc6EQ6rzqM4KbIzXUSTmRGX7kahuXrBh9VVbX5cx/bqJJQE291X7+zjn
	 Od660YehFwT8Rca9kuXTiGJeUUXxBt0K9MiERtRr1b8vxnV027e/K7MesoppYUIQ/kg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797317914;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=sI4A214/a7Wr2p9RhF29e3965LdfC0cWXI2aiHokAS0=;
	b=HusXAUN9t6WxxDHfB6huCGRVCJ0774uKoSyp3LM8fhLQc/Cct5yq57zMIpswkdTE5OmK
	 nqwKuQL68JsuDTazMoIq+xCsKrCo5/+7ydrM3j4DbM/Mp2tlHDuWP7hMYekixvSRvk7Xk
	 BaGi76c+0GjFcWMnKdI7C4TwxipflBTaCMZz7ic4zH1B5eLVFjZ8eY4vqo9bhuRw22HQl
	 dj0AgSepU4VXEtlbke6G2JtG3RZA8hTZ/QttrBdmMtdsBzQ7VpWVTfGCQsPJN/OBAzicA
	 0riCs5fTyFfv/brzXWRlNKcRKBqfvD9rinru39UzH2McJqVhTZdo5HCz3gVaGm6hI7A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797317914;
	bh=sI4A214/a7Wr2p9RhF29e3965LdfC0cWXI2aiHokAS0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=twkd+n5qMvEeXzkXI2WLOxDyWf5fn8KrC7XNHrqVXJD1OFB0XfpQywm0AQHyabJA4
	 m4PXaAtQ24/I0ZspITXJViA+WktHJt2ic7ejafDrQta0ET0/B3cNbwscn2/BIrrrGo
	 +rTVk7wnlGMyPWXTPfvCTKhri9uw5ST2MRcrDc75Qi2oljSkiUz5obby5VitMCJXZN
	 A/bdMAz9VTiKM4uTSPkDW5AeJJ1Vmial4YpjaIaZAeIe0QUyVeM/eYpi4/cHASVYX3
	 h7i61auSDvuQ+QIxMRt6/7oUHQeGGjq9Y0YdxGbFB7Y2e/JbqkUnX95ExvkdWTEod4
	 4ywqhjBvIK12A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E4E1360649;
	Tue, 15 Dec 2026 06:58:33 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 04AF61E3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:58:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EA905400AC
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:58:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9n801hGxTbOq for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 06:58:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8D3094005F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=217.140.110.172
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=217.140.110.172;
 helo=foss.arm.com; envelope-from=sughosh.ganu@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256
 header.s=foss header.b=urYu+hJQ
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8D3094005F
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:58:29 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D6EFA1477;
 Mon, 14 Dec 2026 22:58:25 -0800 (PST)
Received: from localhost (a079122.arm.com [10.164.21.53])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id CB3BE3F86F;
 Mon, 14 Dec 2026 22:58:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1797317908; bh=n4VzO4ooOGpEDBQzktJ1rlbQL5v/p9p6nMkU9b5MVlE=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=urYu+hJQx5EZLGaC7RyCWpYSSq9fHljcWpmvNk9e+XncBa4dY7L04KctDaVGSW6qI
 8TLVzVXHEnf2q4z7F9aNjHndNL+6Ik1865+N/j9qCL7NrzWZh4jfnqidpHQlM/rIhH
 jjWiLA1sg37iArJ0FSvTubC2fsooKDSETf56uGQQ=
Date: Tue, 15 Dec 2026 12:28:16 +0530
From: Sughosh Ganu <sughosh.ganu@arm.com>
To: Harsimran Singh Tungal <harsimransingh.tungal@arm.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>,
 Simon Glass <sjg@chromium.org>, Sughosh Ganu <sughosh.ganu@linaro.org>,
 Abdellatif El Khlifi <abdellatif.elkhlifi@arm.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Jens Wiklander <jens.wiklander@linaro.org>,
 Michal Simek <michal.simek@amd.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Casey Connolly <casey.connolly@linaro.org>,
 Adriano Cordova <adrianox@gmail.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Davidson kumaresan <davidson.kumaresan@arm.com>,
 Adam Johnston <Adam.Johnston@arm.com>,
 Srinivas Kalaga <Srinivas.Kalaga2@arm.com>,
 Alex Chapman <alex.chapman@arm.com>, David Hu <david.hu2@arm.com>
Subject: Re: [PATCH v6 00/24] Introduce Firmware Update Support for Arm PSA
Message-ID: <ayDk-nSSVNoRdM7P@a079122.arm.com>
References: <20260917171810.4122899-1-harsimransingh.tungal@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260917171810.4122899-1-harsimransingh.tungal@arm.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Sep 17, 2026 at 06:17:46PM +0100, Harsimran Singh Tungal wrote:
> This patch series adds Firmware Update (FWU) support for Arm PSA
> Certified platforms [1], enabling U-Boot to serve as
> the FWU Client, with the Secure World acting as the Update Agent that
> manages the firmware store and its metadata.
> 
> This implementation adheres to the Platform Security Firmware Update
> specification [3] for the A-profile Arm Architecture and leverages the
> Trusted Services framework [4] to interact with the Secure World update
> agent. By delegating update management to the Secure World, U-Boot
> handles only the client-side coordination, invoking a well-defined set
> of ABIs over the FF-A interface [5] to deliver update capsules.
> 
> Key features include:
> 
> - Generic, platform-agnostic design.
> - FF-A-based ABI: All interactions between U-Boot and the update agent
>     occur over the FF-A interface, ensuring compatibility across
>     PSA-compliant systems.
> - Multi-payload capsules: Support for capsules containing multiple
>     payloads, start/end markers, signed firmware images.
> - ESRT support: Capsule payloads may be signed for authenticity, and
>     U-Boot can populate the EFI System Resource Table (ESRT) for
>      OS-level firmware management.
> - On-disk and standard capsule handling.

Highlighting the changes suggested, based on my reading of the
patches. This was discussed offline with Abdel and Harsimran.

* The patches seem to be adding unrelated changes which are not
  specified by the commit message. Suggested adding the ABI
  functionality in separate, prior commits.
* The config FWU_NUM_IMAGES_PER_BANK can be dropped, as the FWU update
  agent provides information on the updatable images as part of the
  FWU directory read.
* Fetch the capsule data through a helper defined in efi_capsule.c
  instead of accessing the variable directly.
* The FWU update client functionality should be kept separate from the
  normal world FWU update, which is enabled through
  CONFIG_FWU_MULTI_BANK_UPDATE. This simplifies most of the post
  update processing like acceptance/rejection of updated images.
* The patch "fwu_arm_psa: Add ExitBootServices() notification handler"
  adds logic for image acceptance at ExitBootServices. However, this
  is platform policy, and this logic should be kept separate from the
  FWU update client module, which should be generic. The platform
  policy based logic can be moved to the board file.

-sughosh

> 
> For implementation details, please refer to the documentation [6].
> Testing logs for standard and on-disk capsule update flows on
> Corstone-1000 FVP are included below.
> 
> Changes in v6:
> 
> * As suggested by Sughosh:
>   - Addressed review feedback by separating Arm PSA FWU from the existing
>     normal-world FWU multi-bank implementation.
>   - Moved PSA FWU code and Kconfig/Makefile integration from lib/fwu_updates to
>     lib/efi_loader.
>   - Dropped v5 changes to lib/fwu_updates/{Kconfig,Makefile,fwu.c}. PSA FWU no
>     longer extends the generic FWU update path.
>   - Made CONFIG_FWU_ARM_PSA mutually exclusive with CONFIG_FWU_MULTI_BANK_UPDATE.
>   - Reworked PSA FWU trial-state and image-acceptance handling to use the cached
>     PSA FWU directory from Secure world instead of generic FWU metadata.
>   - Reworked Corstone-1000 active-index handling to read and validate FWU
>     metadata directly for kernel setup.
> * Rebased on master.
> 
> Regards,
> Harsimran Singh Tungal
> 
> [1]: PSA: https://www.psacertified.org
> [2]: Corstone-1000: https://developer.arm.com/Processors/Corstone-1000
> [3]: DEN0118 v1.0 A specification: https://developer.arm.com/documentation/den0118/latest 
> [4]: Trusted Services documentation: https://trusted-services.readthedocs.io/en/stable
> [5]: FF-A interface: doc/arch/arm64.ffa.rst
> [6]: Documentation of the FWU for Arm PSA support: doc/develop/uefi/fwu_arm_psa.rst
> [7]: Arm PSA FWU logs when used for on-disk capsule update in Corstone-1000
> 
> Testing:
> The implementation has been tested on Corstone-1000 FVP with both
> standard capsule update and on-disk capsule update flows.
> 
> Tested on Corstone-1000 FVP:
>   - Standard capsule update: passed
>   - On-disk capsule update: passed
>   - ESRT entries verified from Linux after update
> 
> Testing logs for standard capsule update:
> 
> A trimmed standard capsule update log is included below.
> 
> ```
> CapsuleApp: capsule block/size              0xDCF56040/0x867B5A
> FWU: Updating 4 payload(s)
> resetting ...
> NOTICE:  BL2: v2.14.2(debug):lts-v2.14.2-dirty
> ...
> U-Boot 2026.07 (Sep 08 2026 - 15:59:00 +0000) corstone1000 aarch64 
> ...
> FWU: System booting in Trial State
> ...
> Poky (Yocto Project Reference Distro) 5.2 corstone1000-fvp /dev/ttyAMA0
> ...
> root@corstone1000-fvp:~# reboot
> ...
> U-Boot 2026.07 (Sep 08 2026 - 15:59:00 +0000) corstone1000 aarch64 
> ...
> FWU: System booting in Regular State
> ...
> Poky (Yocto Project Reference Distro) 5.2 corstone1000-fvp /dev/ttyAMA0
> 
> corstone1000-fvp login:
> 
> root@corstone1000-fvp:~# cat /sys/firmware/efi/esrt/entries/entry*/*
> 0x0
> f1d883f9-dfeb-5363-98d8-686ee3b69f4f
> 1
> 6
> 0
> 6
> 0
> 0x0
> 7fad470e-5ec5-5c03-a2c1-4756b495de61
> 1
> 6
> 0
> 6
> 0
> 0x0
> f1933675-5a8c-5b6d-9ef4-846739e89bc8
> 1
> 6
> 0
> 6
> 0
> 0x0
> f771aff9-c7e9-5f99-9eda-2369dd694f61
> 1
> 6
> 0
> 6
> 0
> 
> root@corstone1000-fvp:~# 
> ```
>  
> Testing logs for On-Disk capsule update:
> 
> A trimmed on-disk capsule update log is included below for one payload
> 
> ```
> CapsuleApp: capsule block/size              0xDCF61040/0x867B5A
> Found EFI system partition on Boot0001: OnDiskFWU
> FS2:;HD0b:;BLK4: 
> Succeed to write corstone1000-fvp-v6.uefi.capsule
> resetting ...
> NOTICE:  BL2: v2.14.2(debug):lts-v2.14.2-dirty
> ...
> U-Boot 2026.07 (Sep 08 2026 - 15:59:00 +0000) corstone1000 aarch64 
> ...
> FWU: System booting in Regular State
> FWU: ABI version 1.0 detected
> FWU: Updating 1 payload(s)
> Applying capsule corstone1000-fvp-v6.uefi.capsule succeeded.
> Reboot after firmware update.
> NOTICE:  BL2: v2.14.2(debug):lts-v2.14.2-dirty
> ...
> U-Boot 2026.07 (Sep 08 2026 - 15:59:00 +0000) corstone1000 aarch64 
> ...
> FWU: System booting in Trial State
> ...
> Poky (Yocto Project Reference Distro) 5.2 corstone1000-fvp /dev/ttyAMA0
> ...
> root@corstone1000-fvp:~# reboot
> ...
> U-Boot 2026.07 (Sep 08 2026 - 15:59:00 +0000) corstone1000 aarch64 
> ...
> FWU: System booting in Regular State
> ...
> Poky (Yocto Project Reference Distro) 5.2 corstone1000-fvp /dev/ttyAMA0
> 
> corstone1000-fvp login:
> 
> root@corstone1000-fvp:~# cat /sys/firmware/efi/esrt/entries/entry*/*
> 0x0
> f1d883f9-dfeb-5363-98d8-686ee3b69f4f
> 0
> 6
> 0
> 6
> 0
> 0x0
> 7fad470e-5ec5-5c03-a2c1-4756b495de61
> 0
> 0
> 0
> 0
> 0
> 0x0
> f1933675-5a8c-5b6d-9ef4-846739e89bc8
> 0
> 0
> 0
> 0
> 0
> 0x0
> f771aff9-c7e9-5f99-9eda-2369dd694f61
> 0
> 0
> 0
> 0
> 0
> root@corstone1000-fvp:~# 
> ```
> Link to v5: https://lore.kernel.org/all/20250926141351.1755829-1-abdellatif.elkhlifi@arm.com/
> 
> Cc: Tom Rini <trini@konsulko.com>
> Cc: Simon Glass <sjg@chromium.org>
> Cc: Sughosh Ganu <sughosh.ganu@linaro.org>
> Cc: Abdellatif El Khlifi <abdellatif.elkhlifi@arm.com>
> Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>
> Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>
> Cc: Jens Wiklander <jens.wiklander@linaro.org>
> Cc: Michal Simek <michal.simek@amd.com>
> Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>
> Cc: Casey Connolly <casey.connolly@linaro.org>
> Cc: Adriano Cordova <adrianox@gmail.com>
> Cc: Mattijs Korpershoek <mkorpershoek@kernel.org>
> Cc: Davidson kumaresan <davidson.kumaresan@arm.com>
> Cc: Adam Johnston <Adam.Johnston@arm.com>
> Cc: Srinivas Kalaga <Srinivas.Kalaga2@arm.com>
> Cc: Alex Chapman <alex.chapman@arm.com>
> Cc: David Hu <david.hu2@arm.com>
> 
> Abdellatif El Khlifi (23):
>   arm_ffa: Add FFA_MEM_SHARE support
>   arm_ffa: Add FFA_MEM_RECLAIM support
>   arm_ffa: sandbox: Replace the emulator error log with debug log
>   arm_ffa: sandbox: Improve the readability of clearing the X registers
>   arm_ffa: sandbox: Add FFA_MEM_SHARE emulation
>   arm_ffa: sandbox: Add FFA_MEM_SHARE tests
>   arm_ffa: sandbox: Add FFA_MEM_RECLAIM emulation
>   arm_ffa: sandbox: Add FFA_MEM_RECLAIM tests
>   fwu_arm_psa: Initialize the update agent
>   fwu_arm_psa: Read the FWU directory through get_image_info()
>   fwu_arm_psa: Add staging ABIs
>   efi_loader: fwu_arm_psa: Add set_image() support
>   efi_loader: fwu_arm_psa: Allow keeping the FMP payload header
>   efi_loader: fwu_arm_psa: Skip accepting payload after set_image()
>   efi_loader: fwu_arm_psa: Disable trial state handling
>   fwu_arm_psa: Add FWU acceptance mechanism
>   fwu_arm_psa: Add ESRT support
>   fwu_arm_psa: Add ExitBootServices() notification handler
>   fwu_arm_psa: corstone1000: Enable FWU support
>   fwu_arm_psa: corstone1000: Read active index for kernel setup
>   fwu_arm_psa: corstone1000: Notify SE Proxy SP on ExitBootServices()
>   fwu_arm_psa: corstone1000: Set Boot0001 for on-disk FWU
>   fwu_arm_psa: Document FWU support for Arm PSA
> 
> Emekcan Aras (1):
>   efi_loader: capsule: Add runtime capsule flags checks
> 
>  MAINTAINERS                                   |    9 +
>  .../include/asm/sandbox_arm_ffa_priv.h        |   21 +-
>  board/armltd/corstone1000/corstone1000.c      |  406 ++++-
>  board/armltd/corstone1000/corstone1000.env    |    8 +
>  configs/corstone1000_defconfig                |   15 +-
>  doc/arch/arm64.ffa.rst                        |    4 +
>  doc/develop/uefi/fwu_arm_psa.rst              |  154 ++
>  doc/develop/uefi/index.rst                    |    1 +
>  drivers/firmware/arm-ffa/arm-ffa-uclass.c     |  285 ++-
>  drivers/firmware/arm-ffa/arm-ffa.c            |    4 +-
>  drivers/firmware/arm-ffa/ffa-emul-uclass.c    |  108 +-
>  drivers/firmware/arm-ffa/sandbox_ffa.c        |    4 +-
>  include/arm_ffa.h                             |  128 +-
>  include/arm_ffa_priv.h                        |  153 +-
>  include/efi_api.h                             |    3 +
>  include/efi_loader.h                          |    3 +
>  include/fwu_arm_psa.h                         |  422 +++++
>  lib/efi_loader/Kconfig                        |   53 +
>  lib/efi_loader/Makefile                       |    1 +
>  lib/efi_loader/efi_capsule.c                  |   45 +-
>  lib/efi_loader/efi_firmware.c                 |   32 +-
>  lib/efi_loader/fwu_arm_psa.c                  | 1616 +++++++++++++++++
>  test/dm/ffa.c                                 |   73 +-
>  23 files changed, 3458 insertions(+), 90 deletions(-)
>  create mode 100644 doc/develop/uefi/fwu_arm_psa.rst
>  create mode 100644 include/fwu_arm_psa.h
>  create mode 100644 lib/efi_loader/fwu_arm_psa.c
> 
> -- 
> 2.43.0
> 

-sughosh
