Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B98B606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 19:12:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ioEFeICS;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=CAKKDYCu
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id ACDDD60806;
	Fri,  4 Dec 2026 19:12:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4ccsZNwfQQJ1; Fri,  4 Dec 2026 19:12:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1ACFA6067A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796411572;
	b=G9Y0KN4kKc8rQS9MSuDdkxnR/2dwX9s29aeT13so7BPVqZS3UFEsZ/JmOz/dWZwJtQ1x
	 ZAdvC3DCYWJ7mutgCSaPrAOyzGHeU3zE9lE8cUNwsoODQUIpRdCnqGt9EuVWbk5VGuLhP
	 7xb1vc7d9mvq0TRwSOrC7ero7A+RiHETJ4XqgwRP2VRcuSGt4o92VTOlc+UbgWRjJnv6I
	 EASOcu4UeoLjPxlC1iZXLOwDvn07ctPnSA/6GZGnfPRfwQr3tU3zPml4TwUsBrytH1Lde
	 67Hhz9jad45PodDxBml6LJuCR6x9yEr2OQjflUD9bzOr+GVN0OqQ+KdBW2FZ/ISPiAQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796411572;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=86Z3LKZrNSzzSldpKkH3wALxeZQTRmrT+4xz30GmA68=;
	b=Bc+R/pzmunN/yMA2aC5yKzl3Rft2ey+eaNpg2Od2QzG521KI47g4/1FXrCfauAX03yKf
	 ayP9ThekjwClysHmvZz+10ccJBrpyU5Ggt+IFcWPLXVoahVLFfwgCNC+THv4uZ4BS3/dO
	 3hCU3LXPPMTtcDZAthewi6Tt/KUupXmNDGzGlHbLTs824geJrwDPQbXHKbb0w861PIp/O
	 OMhwwRigkriojxVW3XG4Ly2IG74eDiTpCPIK/HzLSPALmjn34GjyUfweWeOLYVe+z8jif
	 L5ijtJqvuAR1ITgeVI5NbJhIIZApX49r2uL55OQeLf2sYgP/OSobmYvV47xnYA+5u5w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796411572;
	bh=86Z3LKZrNSzzSldpKkH3wALxeZQTRmrT+4xz30GmA68=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ioEFeICSMYSWG10+yYDSkPSRoaCG03Eim1FpwKw73JUa+HSYFHOUnuZHhdkCkyIo0
	 Ge68mlkHTUWB7H050e3zSQUsLD2YNTsZj/6PwyvhgaQG5uzv1d5cMj+kXF3NYxgRV8
	 Y1G1U1vmftAEu3V8BGTrC2ZdyOqHgzuFHqSkp6gw9ljP8NNUOpd2nhT7fBVIor9p4c
	 fx8+PvCbiAAStC4q96TsHqYBrOFrG7CNw1gToEnDwUDNiMt1+pJ9sYNki4dNSdMQe5
	 Z14bnL0y3Nk1l7huYD1RJfJSKQ1wjuxbI28dFBN5qRV4iql1kI3+PeyENnig66pIrg
	 QwABqLgJrtwiw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1ACFA6067A;
	Fri,  4 Dec 2026 19:12:52 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C574A158
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 19:12:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C274E400E9
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 19:12:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VAMpr_3cNjeM for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 19:12:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 986E740068
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:1600:19:5550::190c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:1600:19:5550::190c; helo=smtp-190c.mail.infomaniak.ch;
 envelope-from=foss+uboot@0leil.net; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=CAKKDYCu
Received: from smtp-190c.mail.infomaniak.ch (smtp-190c.mail.infomaniak.ch
 [IPv6:2001:1600:19:5550::190c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 986E740068
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 19:12:47 +0000 (UTC)
Received: from smtp-4-0000.mail.infomaniak.ch (smtp-4-0000.mail.infomaniak.ch
 [10.7.10.107])
 by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jh1NF3TtkzMJL
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 20:12:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796411565;
 bh=86Z3LKZrNSzzSldpKkH3wALxeZQTRmrT+4xz30GmA68=;
 h=From:Subject:Date:To:Cc:From;
 b=CAKKDYCugMod400YAjPTemPEu2N/MQmxjNrp7YJMhFD68ToDtp2cQF7XNFpDvbYmD
 7v2cfg0CE99qPnW41ppGq6Pr+Y6TKly3Wmg0vqn1hRNjuhaVeH2MDHiR9PUkpaiTPR
 +g3Z3sI84pqUq5ubSV1MyY21lOJWWgofFimdEu6xWq0nHLOM7VfNBvLhqz/miChp0D
 441+VCepEiS+Jm0xJk0B3NWKX8OWuuUp45P8v7WsOUEEIhQlg7F3HLIraSY8xbPJ5c
 F5MpqQgC+u2BwQFWFLan6QriJZG0gPU9lq4TMBnDvVdFUMdr9IWiwQEnW394n/WMGO
 03s64kzfcv+7w==
Received: from unknown by smtp-4-0000.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jh1NC68FWzvGg; Fri,  4 Dec 2026 20:12:43 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Subject: [PATCH 0/4] CI: skip fewer tests
Date: Fri, 04 Dec 2026 20:12:26 +0100
Message-Id: <20261204-ci-skip-fewer-tests-v1-0-73888fc35b8d@cherry.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQ6CQAwF0Ks0f00TGBHNXMW4YGrRaoJkOgoJ4
 e5GXb7NW+GaTR2RVmR9m9tzRKSmIsitH6/KdkEkhDp0TahbFmN/2MSDzpq5qBdnSXI8pF3b77u
 EijBlHWz5rafz3/5Kd5XyrbBtHyxZHwV3AAAA
X-Change-ID: 20261204-ci-skip-fewer-tests-cbc87b34a56b
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Yao Zi <me@ziyao.cc>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>
X-Mailer: b4 0.17-dev
X-Infomaniak-Routing: alpha
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Our CI skips a lot of tests, this adds some back that are easy.

It's mostly due to missing packages in the container image. Of course,
the changes made in this series only apply once we have a new container
image published to DockerHub and we update .gitlab-ci.yml to make use of
it.

There are other tests that are skipped and I have not investigated.

test/py/tests/test_upl.py::test_upl_handoff is skipped, because it is
specific to sandbox_vpl board, but the job has an allow-list which
doesn't contain it. Unfortunately, adding it doesn't work, as I get:
 _______________________________ test_upl_handoff _______________________________
 test/py/tests/test_upl.py:29: in test_upl_handoff
     ubman.restart_uboot_with_flags(flags, use_dtb=False)
 test/py/console_sandbox.py:80: in restart_uboot_with_flags
     return self.restart_uboot(expect_reset)
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
 test/py/console_base.py:558: in restart_uboot
     self.ensure_spawned(expect_reset)
 test/py/console_base.py:522: in ensure_spawned
     self.wait_for_boot_prompt(loop_num = loop_num)
 test/py/console_base.py:222: in wait_for_boot_prompt
     raise BootFail('Bad pattern found on SPL console: ' +
 E   spawn.BootFail: Bad pattern found on SPL console: error_please_reset
 ----------------------------- Captured stdout call -----------------------------
 /tpl/u-boot-tpl
 Failed to read RAM buffer '/tmp/sandbox_vpl/ram.bin': -1
 U-Boot TPL 2027.01-rc3-g53296b816e64 (Dec 04 2026 - 18:02:42 +0000)
 TPL: Unsupported Boot Device!
 Trying to boot from upl
 Error: -524
 TPL: Unsupported Boot Device!
 TPL: failed to boot from all boot devices
 ### ERROR ### Please RESET the board ###
 ------------ generated xml file: /tmp/test-sandbox_vpl/results.xml -------------

test_sqfs_load in test/py/tests/test_fs/test_squashfs/test_sqfs_load.py
and test_sqfs_ls in test/py/tests/test_fs/test_squashfs/test_sqfs_ls.py
depend on mksquashfs, which should be rather easy to mitigate by adding
squashfs-tools to the container image. However, the test_sqfs_ls.py is
extremely flaky, failing more often than not. When it does, this is what
I get:
_________________________________ test_sqfs_ls _________________________________
test/py/tests/test_fs/test_squashfs/test_sqfs_ls.py:140: in test_sqfs_ls
    sqfs_run_all_ls_tests(ubman)
test/py/tests/test_fs/test_squashfs/test_sqfs_ls.py:100: in sqfs_run_all_ls_tests
    sqfs_ls_at_symlink(ubman)
test/py/tests/test_fs/test_squashfs/test_sqfs_ls.py:70: in sqfs_ls_at_symlink
    assert output == output_subdir
E   AssertionError: assert '** Cannot find directory. **' == '      100   ...(s), 0 dir(s)'
E     
E     + ** Cannot find directory. **
E     -       100   subdir-file
E     - 
E     - 
E     - 
E     - 1 file(s), 0 dir(s)
During handling of the above exception, another exception occurred:
test/py/tests/test_fs/test_squashfs/test_sqfs_ls.py:144: in test_sqfs_ls
    raise AssertionError
E   AssertionError
----------------------------- Captured stdout call -----------------------------
/u-boot
pinctrl_select_state_full() sandbox_serial serial: pinctrl_select_state_full: uclass_get_device_by_phandle_id: err=-19
U-Boot 2027.01-rc3-g53296b816e64 (Dec 04 2026 - 17:53:54 +0000)
Reset Status: WARM Reset Status: COLD
Model: sandbox
DRAM:  256 MiB
Core:  319 devices, 110 uclasses, devicetree: board, universal payload active
WDT:   Not starting wdt-gpio-toggle
WDT:   Not starting wdt-gpio-level
WDT:   Not starting wdt@0
NAND:  4104 MiB
MMC:   Can't map file 'mmc1.img': Invalid argument
   sandbox_mmc_probe() mmc1: Unable to map file 'mmc1.img'
Can't map file 'mmc1.img': Invalid argument
   sandbox_mmc_probe() mmc1: Unable to map file 'mmc1.img'
           mmc_probe() mmc1 - probe failed: -1
mmc2: 2 (SD)Can't map file 'mmc1.img': Invalid argument
   sandbox_mmc_probe() mmc1: Unable to map file 'mmc1.img'
, mmc0: 0 (SD)
Loading Environment from nowhere... OK
In:    serial,cros-ec-keyb,usbkbd
Out:   serial,vidconsole
Err:   serial,vidconsole
Model: sandbox
Net:   eth0: eth@10002000, eth5: eth@10003000, eth3: sbe5, eth6: eth@10004000, eth8: phy-test-eth, eth4: dsa-test-eth, eth2: lan0, eth7: lan1
Hit any key to stop autoboot: 0
=> =>  host bind 0 /tmp/sandbox/default
=> => sqfsls host 0
            empty-dir/
     1000   f1000
     4096   f4096
     5096   f5096
            subdir/
    <SYM>   sym
Inode not found.
4 file(s), 2 dir(s)
=> => sqfsls host 0 /
            empty-dir/
     1000   f1000
     4096   f4096
     5096   f5096
            subdir/
    <SYM>   sym
Inode not found.
4 file(s), 2 dir(s)
=> => sqfsls host 0
            empty-dir/
     1000   f1000
     4096   f4096
     5096   f5096
            subdir/
    <SYM>   sym
Inode not found.
4 file(s), 2 dir(s)
=> => sqfsls host 0 empty-dir
Empty directory.
=> => sqfsls host 0 subdir
      100   subdir-file
1 file(s), 0 dir(s)
=> => sqfsls host 0 sym
** Cannot find directory. **
=> => sqfsls host 0 subdir
      100   subdir-file
1 file(s), 0 dir(s)
=> 
-------------- generated xml file: /tmp/test-sandbox/results.xml ---------------

Then we have a bunch of tests skipped because we don't have a board with
the necessary Kconfig symbol enabled:

== missing non-sandbox config with CMD_AVB and CMD_MMC
test/py/tests/test_android/test_avb.py::test_avb_mmc_read SKIPPED
test/py/tests/test_android/test_avb.py::test_avb_mmc_uuid SKIPPED

== missing defconfig with CONFIG_QFW_SMBIOS
test/py/tests/test_smbios.py::test_cmd_smbios_qemu SKIPPED

== missing defconfig with CMD_USB_MASS_STORAGE
test/py/tests/test_ums.py::test_ums[NOTSET-NOTSET] SKIPPED

== missing defconfig with CONFIG_CMD_ZYNQMP
test/py/tests/test_zynqmp_rpu.py::test_zynqmp_rpu_app_load_lockstep SKIPPED
test/py/tests/test_zynqmp_rpu.py::test_zynqmp_rpu_app_load_negative SKIPPED
test/py/tests/test_zynqmp_rpu.py::test_zynqmp_rpu_app_load_split SKIPPED
test/py/tests/test_zynqmp_secure.py::test_zynqmp_secure_boot_image SKIPPED
test/py/tests/test_zynqmp_secure.py::test_zynqmp_secure_boot_img_kup SKIPPED

== missing defconfig with CMD_LOG enabled
test/py/tests/test_log.py::test_log_format SKIPPED

Then some others likely due to no board having a proper config set (this
is something related to the test environment for boards, haven't looked
into it yet, this likely involves u-boot-test-hooks or something):

== missing env__bootstage_cmd_file
test/py/tests/test_bootstage.py::test_bootstage_stash_and_unstash SKIPPED

== empty env__usb_dev_port parameter (and likely missing dfu-util)
test/py/tests/test_dfu.py::test_dfu[NOTSET-NOTSET] SKIPPED

== board "None" not... => I'm suspecting we're missing a role in the config for qemu-x86_64
test/py/tests/test_distro.py::test_distro SKIPPED

== suspecting missing env__efi_helloworld_net_http_test_skip
test/py/tests/test_efi_loader.py::test_efi_helloworld_net_http SKIPPED

test/py/tests/test_event_dump.py::test_event_dump SKIPPED

== missing env__fpga_under_test
test/py/tests/test_fpga.py::test_fpga_info_fail SKIPPED
test/py/tests/test_fpga.py::test_fpga_info_list SKIPPED
test/py/tests/test_fpga.py::test_fpga_info SKIPPED
test/py/tests/test_fpga.py::test_fpga_info_variable SKIPPED
test/py/tests/test_fpga.py::test_fpga_loadbp SKIPPED
test/py/tests/test_fpga.py::test_fpga_loadb SKIPPED
test/py/tests/test_fpga.py::test_fpga_load_fail SKIPPED
test/py/tests/test_fpga.py::test_fpga_loadfs_fail SKIPPED
test/py/tests/test_fpga.py::test_fpga_loadfs SKIPPED
test/py/tests/test_fpga.py::test_fpga_loadmk_fail SKIPPED
test/py/tests/test_fpga.py::test_fpga_loadmk_fit_external SKIPPED
test/py/tests/test_fpga.py::test_fpga_loadmk_fit SKIPPED
test/py/tests/test_fpga.py::test_fpga_loadmk_fit_variable_fpgadata SKIPPED
test/py/tests/test_fpga.py::test_fpga_loadmk_fit_variable_fpga SKIPPED
test/py/tests/test_fpga.py::test_fpga_loadmk_fit_variable SKIPPED
test/py/tests/test_fpga.py::test_fpga_loadmk_legacy_gz SKIPPED
test/py/tests/test_fpga.py::test_fpga_loadmk_legacy SKIPPED
test/py/tests/test_fpga.py::test_fpga_loadmk_legacy_variable_fpgadata SKIPPED
test/py/tests/test_fpga.py::test_fpga_loadmk_legacy_variable_fpga SKIPPED
test/py/tests/test_fpga.py::test_fpga_loadmk_legacy_variable SKIPPED
test/py/tests/test_fpga.py::test_fpga_loadp SKIPPED
test/py/tests/test_fpga.py::test_fpga_load SKIPPED

== missing env__net_dhcp_server
test/py/tests/test_fpga.py::test_fpga_secure_bit_auth SKIPPED
test/py/tests/test_fpga.py::test_fpga_secure_bit_img_auth_kup SKIPPED

== missing env__gpio_dev_config
test/py/tests/test_gpio.py::test_gpio_clear_generic SKIPPED
test/py/tests/test_gpio.py::test_gpio_input_generic SKIPPED
test/py/tests/test_gpio.py::test_gpio_pins_generic SKIPPED
test/py/tests/test_gpio.py::test_gpio_pins_input_output_generic SKIPPED
test/py/tests/test_gpio.py::test_gpio_set_generic SKIPPED
test/py/tests/test_gpio.py::test_gpio_status_all_generic SKIPPED
test/py/tests/test_gpio.py::test_gpio_toggle_generic SKIPPED

== missing env__i2c_device_test
test/py/tests/test_i2c.py::test_i2c_bus SKIPPED
test/py/tests/test_i2c.py::test_i2c_dev SKIPPED
test/py/tests/test_i2c.py::test_i2c_probe_all_buses SKIPPED
test/py/tests/test_i2c.py::test_i2c_probe SKIPPED

== missing env__i2c_eeprom_device_test
test/py/tests/test_i2c.py::test_i2c_eeprom SKIPPED

== Setup failed for filesystem: fat12
test/py/tests/test_fs/test_fs_fat.py::TestFsFat::test_fs_fat1[fat12] SKIPPED
== missing env__mdio_util_test
test/py/tests/test_mdio.py::test_mdio_list SKIPPED
test/py/tests/test_mdio.py::test_mdio_read SKIPPED
test/py/tests/test_mdio.py::test_mdio_write SKIPPED

== missing env__memtest
test/py/tests/test_memtest.py::test_memtest_ddr SKIPPED
test/py/tests/test_memtest.py::test_memtest_negative SKIPPED

== missing env__mii_device_test
test/py/tests/test_mii.py::test_mii_dump SKIPPED
test/py/tests/test_mii.py::test_mii_list SKIPPED
test/py/tests/test_mii.py::test_mii_read SKIPPED
test/py/tests/test_mii.py::test_mii_set_device SKIPPED

== missing env__mmc_device_test_skip
test/py/tests/test_mmc.py::test_mmc_list SKIPPED
test/py/tests/test_mmc.py::test_mmc_dev SKIPPED
test/py/tests/test_mmc.py::test_mmc_ext2load SKIPPED
test/py/tests/test_mmc.py::test_mmc_ext2ls SKIPPED
test/py/tests/test_mmc.py::test_mmc_ext4load_ext4write SKIPPED
test/py/tests/test_mmc.py::test_mmc_ext4ls SKIPPED
test/py/tests/test_mmc.py::test_mmc_fatload_fatwrite SKIPPED
test/py/tests/test_mmc.py::test_mmc_fatls_fatinfo SKIPPED
test/py/tests/test_mmc.py::test_mmc_fat_read_write_files SKIPPED
test/py/tests/test_mmc.py::test_mmc_info SKIPPED
test/py/tests/test_mmc.py::test_mmcinfo SKIPPED
test/py/tests/test_mmc.py::test_mmc_load SKIPPED
test/py/tests/test_mmc.py::test_mmc_ls SKIPPED
test/py/tests/test_mmc.py::test_mmc_part SKIPPED
test/py/tests/test_mmc.py::test_mmc_rescan SKIPPED
test/py/tests/test_mmc.py::test_mmc_save SKIPPED

== missing env__mmc_dev_config/env__mmc_rd_config/ keys (is_emmc/devid)
test/py/tests/test_mmc_rd.py::test_mmc_dev[NOTSET] SKIPPED
test/py/tests/test_mmc_rd.py::test_mmc_info[NOTSET] SKIPPED
test/py/tests/test_mmc_rd.py::test_mmc_rd[NOTSET] SKIPPED
test/py/tests/test_mmc_rd.py::test_mmc_rescan[NOTSET] SKIPPED

== missing env__mmc_wr_config keys (is_emmc/devid)
test/py/tests/test_mmc_wr.py::test_mmc_wr[NOTSET] SKIPPED

== missing env__nand_device_test
test/py/tests/test_nand.py::test_nand_erase_all SKIPPED
test/py/tests/test_nand.py::test_nand_erase_block SKIPPED
test/py/tests/test_nand.py::test_nand_read_twice SKIPPED
test/py/tests/test_nand.py::test_nand_write_twice SKIPPED

== missing env__pxe_boot_test_skip
test/py/tests/test_net_boot.py::test_net_pxe_boot_config_invalid SKIPPED
test/py/tests/test_net_boot.py::test_net_pxe_boot_config SKIPPED
test/py/tests/test_net_boot.py::test_net_pxe_boot SKIPPED

== missing env__tftp_boot_test_skip
test/py/tests/test_net_boot.py::test_net_tftpboot_boot SKIPPED

== missing env__net_dhcp6_server
test/py/tests/test_net.py::test_net_dhcp6 SKIPPED

== missing env__net_dhcp_server
test/py/tests/test_net.py::test_net_dhcp_abort SKIPPED

== missing env__router_on_net
test/py/tests/test_net.py::test_net_network_discovery SKIPPED

== missing env__net_static_env_vars
test/py/tests/test_net.py::test_net_nfs SKIPPED
test/py/tests/test_net.py::test_net_pxe_get SKIPPED
test/py/tests/test_net.py::test_net_setup_static SKIPPED
test/py/tests/test_net.py::test_net_tftpput SKIPPED
test/py/tests/test_net.py::test_net_tftpsrv SKIPPED

== missing env__reset_test
test/py/tests/test_reset.py::test_reset SKIPPED
test/py/tests/test_reset.py::test_reset_w SKIPPED

== missing sandbox defconfig with CONFIG_SANDBOX_CRASH_RESET
test/py/tests/test_sandbox_exit.py::test_exception_reset SKIPPED

== missing env__saveenv_test
test/py/tests/test_saveenv.py::test_saveenv SKIPPED

== missing env__scsi_device_test
test/py/tests/test_scsi.py::test_scsi_dev SKIPPED
test/py/tests/test_scsi.py::test_scsi_info SKIPPED
test/py/tests/test_scsi.py::test_scsi_part SKIPPED
test/py/tests/test_scsi.py::test_scsi_scan SKIPPED

== got empty paramater (env__sf_config?)
test/py/tests/test_sf.py::test_sf_erase[NOTSET] SKIPPED
test/py/tests/test_sf.py::test_sf_read[NOTSET] SKIPPED
test/py/tests/test_sf.py::test_sf_read_twice[NOTSET] SKIPPED
test/py/tests/test_sf.py::test_sf_update[NOTSET] SKIPPED

== missing env__spi_device_test
test/py/tests/test_spi.py::test_spi_erase_all SKIPPED
test/py/tests/test_spi.py::test_spi_erase_block SKIPPED
test/py/tests/test_spi.py::test_spi_lock_unlock SKIPPED
test/py/tests/test_spi.py::test_spi_negative SKIPPED
test/py/tests/test_spi.py::test_spi_read_twice SKIPPED
test/py/tests/test_spi.py::test_spi_write_continues SKIPPED
test/py/tests/test_spi.py::test_spi_write_twice SKIPPED
test/py/tests/test_spl.py::test_spl[NOTSET] SKIPPED

== missing env__usb_device_test_skip
test/py/tests/test_usb.py::test_usb_dev SKIPPED
test/py/tests/test_usb.py::test_usb_ext2load SKIPPED
test/py/tests/test_usb.py::test_usb_ext2ls SKIPPED
test/py/tests/test_usb.py::test_usb_ext4load_ext4write SKIPPED
test/py/tests/test_usb.py::test_usb_ext4ls SKIPPED
test/py/tests/test_usb.py::test_usb_fatload_fatwrite SKIPPED
test/py/tests/test_usb.py::test_usb_fatls_fatinfo SKIPPED
test/py/tests/test_usb.py::test_usb_info SKIPPED
test/py/tests/test_usb.py::test_usb_load SKIPPED
test/py/tests/test_usb.py::test_usb_ls SKIPPED
test/py/tests/test_usb.py::test_usb_part SKIPPED
test/py/tests/test_usb.py::test_usb_reset SKIPPED
test/py/tests/test_usb.py::test_usb_save SKIPPED
test/py/tests/test_usb.py::test_usb_start SKIPPED
test/py/tests/test_usb.py::test_usb_stop SKIPPED
test/py/tests/test_usb.py::test_usb_storage SKIPPED
test/py/tests/test_usb.py::test_usb_tree SKIPPED

== got empty parameter
test/py/tests/test_vpl.py::test_vpl[NOTSET] SKIPPED

== missing env__zynq_aes_readable_file
test/py/tests/test_zynq_secure.py::test_zynq_aes_bitstream SKIPPED
test/py/tests/test_zynq_secure.py::test_zynq_aes_image SKIPPED
test/py/tests/test_zynq_secure.py::test_zynq_aes_partial_bitstream SKIPPED
test/py/tests/test_zynq_secure.py::test_zynq_rsa_image_invalid SKIPPED
test/py/tests/test_zynq_secure.py::test_zynq_rsa_image SKIPPED

Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
Quentin Schulz (4):
      CI: Dockerfile: add opensc for pkcs11-tool binary
      CI: Dockerfile: add zstd
      CI: Dockerfile: add cryptsetup-bin for veritysetup binary
      Gitlab CI: add test_kconfig_spl to the test allow-list for sandbox_spl

 .gitlab-ci.yml          | 2 +-
 tools/docker/Dockerfile | 5 ++++-
 2 files changed, 5 insertions(+), 2 deletions(-)
---
base-commit: 3257d2b37be49c8570b31c0f56adfef15671f76b
base-tree: https://git.u-boot-project.org/u-boot/u-boot.git main
change-id: 20261204-ci-skip-fewer-tests-cbc87b34a56b

Best regards,
--  
Quentin Schulz <quentin.schulz@cherry.de>

